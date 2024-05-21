From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap-cli: init at 0-unstable-2024-05-15
Date: Tue, 21 May 2024 19:24:28 +0000
Message-ID: <304721.rc1608851798@nixpkgs.nixlore.dev>
In-Reply-To: <304721.patch.7041e60248e5@nixpkgs.nixlore.dev>
References: <304721@nixpkgs.nixlore.dev> <304721.patch.7041e60248e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304721#discussion_r1608851798
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/lldap-cli/package.nix b/pkgs/by-name/ll/lldap-cli/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +, jq
> +, makeWrapper
> +, lldap
> +, util-linux
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: rec {
> +  name = "lldap-cli";

Prefer a combination of `pname` and `version`, instead of `name`. If a package is unversioned, the convention is to set the version to `0-unstable-YYYY-MM-DD`, where `YYYY-MM-DD` is where the date of the commit used. [See the section on package naming in `pkgs/README.md`.](https://github.com/NixOS/nixpkgs/blob/c10fb0df312867b0ae47a580818b317a9ae61f21/pkgs/README.md#package-naming)

In this case, `version` should be `0-unstable-2024-05-15`.
