From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: include release number in version
Date: Tue, 14 May 2024 10:27:20 +0000
Message-ID: <310858.rc1599778521@nixpkgs.nixlore.dev>
In-Reply-To: <310858.patch.074b0897bc0f@nixpkgs.nixlore.dev>
References: <310858@nixpkgs.nixlore.dev> <310858.patch.074b0897bc0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310858#discussion_r1599778521
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
> @@ -12,12 +12,15 @@
> [...]
> + release = "20221231";
> +in {
> +  version = "${semver}.${release}";
>    pname = "ncurses" + lib.optionalString (abiVersion == "5") "-abi5-compat";
>  
>    src = fetchurl {
> -    url = "https://invisible-island.net/archives/ncurses/ncurses-${finalAttrs.version}.tar.gz";
> +    url = "https://invisible-island.net/archives/ncurses/ncurses-${semver}.tar.gz";

I believe you can do `lib.versions.majorMinor version` instead of having a `semver`.
