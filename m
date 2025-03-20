From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] erlang_28: 28.0-rc1 -> 28.0-rc2, erlang: stop building web docs
Date: Thu, 20 Mar 2025 20:39:36 +0000
Message-ID: <391632.rc2006422525@nixpkgs.nixlore.dev>
In-Reply-To: <391632.rc2006414151@nixpkgs.nixlore.dev>
References: <391632@nixpkgs.nixlore.dev> <391632.rc2006414151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391632#discussion_r2006422525
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -140,11 +129,9 @@ stdenv.mkDerivation (
> [...]
> -    env = lib.optionalAttrs ((lib.versionAtLeast "28.0-rc1" version) && ex_docSupport) {
> -      # erlang-28.0-rc> warning: jinterface.html redirects to ../lib/jinterface/doc/html/index.html, which does not exist
> -      # erlang-28.0-rc>
> -      # erlang-28.0-rc> warning: odbc.html redirects to ../lib/odbc/doc/html/index.html, which does not exist
> -      EX_DOC_WARNINGS_AS_ERRORS = "false";
> +    env = {
> +      # only build shell/IDE docs and man pages
> +      DOC_TARGETS = "chunks man";

Thanks for the heads up. I may argue for dropping the man pages completely at that point, rather than going back to building erlang twice. I suspect most uses of erlang from Nix are packages and development shells, not host-level installations.
