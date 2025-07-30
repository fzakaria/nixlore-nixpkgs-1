From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ld-audit-search-mod: init at 0-unstable-2025-06-19
Date: Wed, 30 Jul 2025 20:48:16 +0000
Message-ID: <418244.rc2243827141@nixpkgs.nixlore.dev>
In-Reply-To: <418244.patch.7ee186359f28@nixpkgs.nixlore.dev>
References: <418244@nixpkgs.nixlore.dev> <418244.patch.7ee186359f28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418244#discussion_r2243827141
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld-audit-search-mod/package.nix b/pkgs/by-name/ld/ld-audit-search-mod/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  yaml-cpp,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "ld-audit-search-mod";
> +  version = "0-unstable-2025-06-19";
> +
> +  src = fetchFromGitHub {
> +    repo = finalAttrs.pname;

I don't think it makes sense to reuse `finalAttrs.pname` here: if this gets modified with overrideAttrs, you'd unintentionally select a different repo here (that probably doesn't exist).
