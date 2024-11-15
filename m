From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_12: remove
Date: Fri, 15 Nov 2024 07:16:28 +0000
Message-ID: <353158.rc1843289905@nixpkgs.nixlore.dev>
In-Reply-To: <353158.patch.0b3eef7441c4@nixpkgs.nixlore.dev>
References: <353158@nixpkgs.nixlore.dev> <353158.patch.0b3eef7441c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353158#discussion_r1843289905
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -175,8 +167,8 @@ let
>      ] ++ lib.optionals stdenv'.hostPlatform.isMusl (
>        # Using fetchurl instead of fetchpatch on purpose: https://github.com/NixOS/nixpkgs/issues/240141
>        map fetchurl (lib.attrValues muslPatches)
> -    ) ++ lib.optionals stdenv'.hostPlatform.isLinux  [
> -      (if atLeast "13" then ./patches/socketdir-in-run-13+.patch else ./patches/socketdir-in-run.patch)
> +    ) ++ lib.optionals stdenv'.hostPlatform.isLinux [
> +    ./patches/socketdir-in-run-13+.patch

Looks like the unused patchfile is still there?
