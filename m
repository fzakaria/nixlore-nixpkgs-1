From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.holo-layer: init at 0-unstable-2025-06-13
Date: Thu, 10 Jul 2025 07:55:31 +0000
Message-ID: <423955.rc2196905202@nixpkgs.nixlore.dev>
In-Reply-To: <423955.r3004416218@nixpkgs.nixlore.dev>
References: <423955@nixpkgs.nixlore.dev> <423955.r3004416218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423955#discussion_r2196905202
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/holo-layer/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/holo-layer/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    runHook prePatch
> +
> +    substituteInPlace holo-layer.el \
> +      --replace "\"python3\"" \
> +                "\"${python-env.interpreter}\""
> +
> +    runHook postPatch
> +  '';

Use `prePatch` or `postPatch` instead.  The default `patchPhase` does many things such as respecting `patches` and we should keep that.
