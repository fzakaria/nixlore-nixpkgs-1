From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binlore: migrate override lore to package passthru
Date: Sun, 09 Jun 2024 22:51:42 +0000
Message-ID: <311811.rc1632408209@nixpkgs.nixlore.dev>
In-Reply-To: <311811.patch.8f413d8a44d7@nixpkgs.nixlore.dev>
References: <311811@nixpkgs.nixlore.dev> <311811.patch.8f413d8a44d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311811#discussion_r1632408209
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/binlore/default.nix b/pkgs/development/tools/analysis/binlore/default.nix
> @@ -56,58 +56,160 @@ let
> [...]
> +
> +    Writing every override explicitly in a Nix list would be tedious
> +    for large packages, but this small shell DSL enables us to express
> +    many overrides efficiently via pathname expansion/globbing.
> +
> +    Here's a very general example of both functions:
> +
> +    passthru.binlore = (binlore.synthesize finalAttrs.finalPackage ''

Do you plan to support multiple outputs? For example, `glib` has programs in `out`, `bin` and `dev`.
