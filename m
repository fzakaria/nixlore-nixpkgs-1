From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Thu, 06 Nov 2025 16:50:29 +0000
Message-ID: <424464.rc2499872822@nixpkgs.nixlore.dev>
In-Reply-To: <424464.patch.68e6fb9603ab@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev> <424464.patch.68e6fb9603ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#discussion_r2499872822
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/package.nix b/pkgs/by-name/na/navidrome/package.nix
> @@ -10,10 +10,12 @@
> [...]
>    zlib,
>    nixosTests,
>    nix-update-script,
>    ffmpegSupport ? true,
> +  plugins ? [ ],
>  }:
>  
>  buildGo124Module rec {

```suggestion
let
  buildGoModule = buildGo124Module;
in
buildGoModule rec {
```
we might as well update to 125 or the default go version
