From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresqlPackages: fix update scripts with PG versioning scheme
Date: Fri, 08 Aug 2025 07:40:14 +0000
Message-ID: <422133.rc2262181884@nixpkgs.nixlore.dev>
In-Reply-To: <422133.rc2183426117@nixpkgs.nixlore.dev>
References: <422133@nixpkgs.nixlore.dev> <422133.rc2183426117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422133#discussion_r2262181884
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ps/psqlodbc/package.nix b/pkgs/by-name/ps/psqlodbc/package.nix
> @@ -1,27 +1,29 @@
> [...]
>    withUnixODBC ? true,
>    unixODBC,
>  }:
>  
>  assert lib.xor withLibiodbc withUnixODBC;
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {

Not sure I need a `let` block for a single use of this function. I did change to `lib.replaceString "." "_"`, though, which is already much more readable.
