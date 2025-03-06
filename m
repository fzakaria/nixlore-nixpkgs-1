From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: fix cross for FreeBSD
Date: Thu, 06 Mar 2025 21:22:46 +0000
Message-ID: <387727.rc1984069810@nixpkgs.nixlore.dev>
In-Reply-To: <387727.patch.247053e4accc@nixpkgs.nixlore.dev>
References: <387727@nixpkgs.nixlore.dev> <387727.patch.247053e4accc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387727#discussion_r1984069810
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -274,8 +279,8 @@ let
>          ++ lib.optionals jitSupport [ "--with-llvm" ]
>          ++ lib.optionals pamSupport [ "--with-pam" ]
>          # This can be removed once v17 is removed. v18+ ships with it.
> -        ++ lib.optionals (stdenv'.hostPlatform.isDarwin && atLeast "16" && olderThan "18") [
> -          "LDFLAGS_EX_BE=-Wl,-export_dynamic"
> +        ++ lib.optionals (stdenv'.cc.bintools.isLLVM && atLeast "16" && olderThan "18") [
> +          "LDFLAGS_EX_BE=-Wl,--export-dynamic"

This needs to be `-export_dynamic` with a single `-` for darwin.

This is essentially a backport of https://github.com/postgres/postgres/commit/73275f093f8969f4d2353fcc803377350aa650f6.
