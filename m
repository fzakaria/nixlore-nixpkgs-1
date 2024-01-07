From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: announce removal of `buildFlags` and `buildFlagsArray`
Date: Sun, 07 Jan 2024 15:21:35 +0000
Message-ID: <279391.rc1444024631@nixpkgs.nixlore.dev>
In-Reply-To: <279391.patch.b2f0e7301eaa@nixpkgs.nixlore.dev>
References: <279391@nixpkgs.nixlore.dev> <279391.patch.b2f0e7301eaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279391#discussion_r1444024631
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lnd/default.nix b/pkgs/applications/blockchains/lnd/default.nix
> @@ -19,17 +20,7 @@ buildGoModule rec {
>  
>    subPackages = [ "cmd/lncli" "cmd/lnd" ];
>  
> -  preBuild = let
> -    buildVars = {
> -      RawTags = lib.concatStringsSep "," tags;
> -      GoVersion = "$(go version | egrep -o 'go[0-9]+[.][^ ]*')";

These ldflags were not required, upstream reads these values from runtime, see https://github.com/lightningnetwork/lnd/blob/2fb150c8fe827df9df0520ef9916b3afb7b03a8d/build/version.go#L66-L75
