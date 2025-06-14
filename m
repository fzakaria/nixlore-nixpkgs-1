From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] heimdall: Bring back the other platforms
Date: Sat, 14 Jun 2025 00:43:26 +0000
Message-ID: <407464.rc2146319689@nixpkgs.nixlore.dev>
In-Reply-To: <407464.patch.6a293f6a8128@nixpkgs.nixlore.dev>
References: <407464@nixpkgs.nixlore.dev> <407464.patch.6a293f6a8128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407464#discussion_r2146319689
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heimdall/package.nix b/pkgs/by-name/he/heimdall/package.nix
> @@ -54,13 +58,15 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    meta = {
> -    broken = enableGUI && !stdenv.hostPlatform.isLinux;

`$ nix build .#pkgsCross.mingwW64.heimdall-gui`
```
[...]
       error: Package ‘libglvnd-1.7.0’ in /nix/store/9jbf901dxs8y9q364bzhvy9a0fpaqxc8-source/pkgs/by-name/li/libglvnd/package.nix:94 is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-w64-mingw32"
[...]
```

It's broken when enableGUI + isWindows but I guess this line could be dropped since it's considered exotic anyway. Can't test macOS but I trust you that it works.
