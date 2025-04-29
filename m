From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Tue, 29 Apr 2025 13:15:57 +0000
Message-ID: <397658.rc2066358392@nixpkgs.nixlore.dev>
In-Reply-To: <397658.patch.795f25b77353@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev> <397658.patch.795f25b77353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#discussion_r2066358392
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fmpy/default.nix b/pkgs/development/python-modules/fmpy/default.nix
> @@ -0,0 +1,215 @@
> [...]
> +    ''
> +    # C.f. upstream build-wheel CI job
> +    + ''
> +      python native/copy_sources.py
> +
> +      # native/compile_resources.py
> +      substituteInPlace src/fmpy/gui/__init__.py \
> +          --replace-fail "@QT6_LIBEXEC_DIR@" "${qt6.qtbase}/libexec/"

To make it a bit clearer that the derivation is eventually built using Nixpkgs Python setup hooks, maybe it'd be a bit more correct to put this in a `postConfigure`.
