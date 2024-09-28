From: "nanoyaki" <nanoyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lavalink: init at 4.0.8; nixos/lavalink: init
Date: Sat, 28 Sep 2024 15:06:32 +0000
Message-ID: <344687.rc1779583364@nixpkgs.nixlore.dev>
In-Reply-To: <344687.rc1779312990@nixpkgs.nixlore.dev>
References: <344687@nixpkgs.nixlore.dev> <344687.rc1779312990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344687#discussion_r1779583364
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lavalink/package.nix b/pkgs/by-name/la/lavalink/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    systemd

That was due to this warning during runtime:

`o.s.os.linux.LinuxOperatingSystem        : Did not find udev library in operating system. Some features may not work.`

I just tested it again and it doesn't seem to have fixed the issue. 

I'm not sure how to solve this issue. 
I tried installing `libudev` using
```nix
(systemd.override {
  buildLibsOnly = true;
})
```
and `systemdLibs` but neither seem to work.
