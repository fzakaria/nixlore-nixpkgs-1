From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Mon, 07 Jul 2025 14:36:53 +0000
Message-ID: <421125.rc2190292187@nixpkgs.nixlore.dev>
In-Reply-To: <421125.patch.028af7c17dac@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev> <421125.patch.028af7c17dac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#discussion_r2190292187
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -50,6 +50,20 @@ lib.makeOverridable (
> [...]
> +        };
> +      }
> +      // lib.optionalAttrs (githubBase != "github.com") {
> +        identifiers.purlParts = {
> +          type = "generic";
> +          # https://github.com/package-url/purl-spec/blob/main/PURL-TYPES.rst#generic
> +          spec = "${repo}?vcs_url=https://${githubBase}/${owner}/${repo}@${(lib.revOrTag rev tag)}";
> +        };

Same here
