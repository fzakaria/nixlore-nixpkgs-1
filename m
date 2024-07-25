From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxguitar: 1.5.5 -> 1.6.3
Date: Thu, 25 Jul 2024 20:44:40 +0000
Message-ID: <329133.rc1692096854@nixpkgs.nixlore.dev>
In-Reply-To: <329133.patch.8f9dbd094b32@nixpkgs.nixlore.dev>
References: <329133@nixpkgs.nixlore.dev> <329133.patch.8f9dbd094b32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329133#discussion_r1692096854
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/music/tuxguitar/default.nix b/pkgs/applications/editors/music/tuxguitar/default.nix
> @@ -1,17 +1,12 @@
> [...]
> -let metadata = assert stdenv.hostPlatform.system == "i686-linux" || stdenv.hostPlatform.system == "x86_64-linux";
> -  if stdenv.hostPlatform.system == "i686-linux" then
> -    { arch = "x86"; sha256 = "sha256-k4FQrt72VNb5FdYMzxskcVhKlvx8MZelUlLCItxDB7c="; }
> -  else
> -    { arch = "x86_64"; sha256 = "sha256-mj5wVQlY2xFzdulvMdb5Qb5HGwr7RElzIkpOLjaAfGA="; };
> -in stdenv.mkDerivation rec {
> -  version = "1.5.5";
> +stdenv.mkDerivation rec {

```suggestion
stdenvNoCC.mkDerivation rec {
```

I think we could use `stdenvNoCC` here. What do you think?
