From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnatcoll-python3: upgrade from Python 3.9 to Python 3.12
Date: Mon, 21 Oct 2024 14:02:04 +0000
Message-ID: <350003.rc1808888859@nixpkgs.nixlore.dev>
In-Reply-To: <350003.patch.6f1e7c6f158d@nixpkgs.nixlore.dev>
References: <350003@nixpkgs.nixlore.dev> <350003.patch.6f1e7c6f158d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350003#discussion_r1808888859
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ada-modules/gnatcoll/bindings.nix b/pkgs/development/ada-modules/gnatcoll/bindings.nix
> @@ -42,6 +43,24 @@ stdenv.mkDerivation rec {
> [...]
> +      url = "https://github.com/AdaCore/gnatcoll-bindings/commit/cd650de5.patch";
> +      hash = "sha256-4zHTbUnwKdEMpT/KERsZOEN0/QbVqQHboPKKea9IPiA=";
> +    })
> +    (fetchpatch {
> +      # Add a build node in gitlab CI (needed for the patch right after)
> +      url = "https://github.com/AdaCore/gnatcoll-bindings/commit/ad58af47.patch";
> +      hash = "sha256-ljqBT+B7SH5BUiM8pi4NxW9OP3CXug3ZwTP/OWgcb+s=";
> +    })

This patch can be skipped by adding `excludes = [ ".gitlab-ci.yml" ];` to the next one (and recalculating the hash).
