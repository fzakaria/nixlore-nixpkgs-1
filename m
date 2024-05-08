From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop-beta: only build on x86_64-linux
Date: Wed, 08 May 2024 15:09:06 +0000
Message-ID: <310053.rc1594205907@nixpkgs.nixlore.dev>
In-Reply-To: <310053.patch.ed125cf2d431@nixpkgs.nixlore.dev>
References: <310053@nixpkgs.nixlore.dev> <310053.patch.ed125cf2d431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310053#discussion_r1594205907
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -1,6 +1,6 @@
> -{ hostPlatform, callPackage }: {
> -  signal-desktop = if hostPlatform.system == "aarch64-linux"
> +{ targetPlatform, callPackage }: {
> +  signal-desktop = if targetPlatform.system == "aarch64-linux"

```suggestion
{ stdenv, callPackage }: {
  signal-desktop = if stdenv.hostPlatform.system == "aarch64-linux"
```

`targetPlatform` is only relevant when building a compiler, see https://nix.dev/tutorials/cross-compilation.html#platforms.
