From: "t-gebauer" <t-gebauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bumblebee: should not depend on broken nvidia_11_legacy390
Date: Sun, 16 Jun 2024 07:18:36 +0000
Message-ID: <319838.c2171123309@nixpkgs.nixlore.dev>
In-Reply-To: <319838@nixpkgs.nixlore.dev>
References: <319838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319838#issuecomment-2171123309
X-GitHub-Login: t-gebauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. It turns out, the 390 driver is only needed as a runtime dependency for the LD_LIBRARY_PATH for programs run with optirun or primusrun.
This is only needed to run 32bit programs.

So, if we do not need 32bit compatibility, we can simply remove the dependency.
This works with kernel 6.6:
```nix
nixpkgs.overlays = [
   (self: super: {
     bumblebee = super.bumblebee.override {
       nvidia_x11_i686 = null;
       libglvnd_i686 = null;
     };
     primus = super.primus.override {
       primusLib_i686 = null;
     };
   })
];
```

---

2. But why do we even depend on the 390 package for 32bit compatibility libraries?
The new, supported drivers come bundled with 32bit compatibility...
For example:
```console
nix-repl> pkgs.linuxPackages.nvidia_x11.version
"550.78"
nix-repl> pkgs.linuxPackages.nvidia_x11.i686bundled
true
nix-repl> pkgs.linuxPackages.nvidia_x11.lib32  
```
I wonder if we could simply replace `pkgsi686Linux.linuxPackages.nvidia_x11` with `linuxPackages.nvidia_x11.lib32`.
But I don't know how to test this, because I do not have a use for 32bit compatibility...
