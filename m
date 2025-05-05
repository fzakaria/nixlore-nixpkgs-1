From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sklearn-compat: init at 0.1.3, python3packages.imbalanced-learn: fix build
Date: Mon, 05 May 2025 02:21:15 +0000
Message-ID: <392405.rc2072783183@nixpkgs.nixlore.dev>
In-Reply-To: <392405.patch.580ee5ad6a38@nixpkgs.nixlore.dev>
References: <392405@nixpkgs.nixlore.dev> <392405.patch.580ee5ad6a38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392405#discussion_r2072783183
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imbalanced-learn/default.nix b/pkgs/development/python-modules/imbalanced-learn/default.nix
> @@ -60,19 +63,33 @@ buildPythonPackage rec {
> [...]
> +    cd $out/${python.sitePackages}
>    '';
>  
>    disabledTestPaths = [
>      # require tensorflow and keras, but we don't want to
>      # add them to nativeCheckInputs just for this tests
>      "imblearn/keras/_generator.py"
> +    "imblearn/keras/tests/test_generator.py"

maybe these should be directory matches if we'd like to skip all keras tests (same for tensorflow)
