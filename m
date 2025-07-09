From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchhg: use `lib.extendMkDerivation` and support `<pkg>.overrideAttrs`
Date: Wed, 09 Jul 2025 18:31:15 +0000
Message-ID: <423539.rc2195720515@nixpkgs.nixlore.dev>
In-Reply-To: <423539.rc2195699632@nixpkgs.nixlore.dev>
References: <423539@nixpkgs.nixlore.dev> <423539.rc2195699632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423539#discussion_r2195720515
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchhg/default.nix b/pkgs/build-support/fetchhg/default.nix
> @@ -3,39 +3,48 @@
> [...]
> -    impureEnvVars = lib.fetchers.proxyImpureEnvVars;
> +      subrepoClause = lib.optionalString fetchSubrepos "S";
>  
> -    subrepoClause = lib.optionalString fetchSubrepos "S";
> +      outputHashAlgo = if finalAttrs.hash != null && finalAttrs.hash != "" then null else "sha256";
> +      outputHashMode = "recursive";
> +      outputHash =
> +        lib.throwIf (finalAttrs.hash != null && sha256 != null) "Only one of sha256 or hash can be set"

Feel free to open a follow-up PR; if you do please CC me
