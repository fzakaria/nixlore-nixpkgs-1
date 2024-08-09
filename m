From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.locationsharinglib: drop nose dependency; modernize
Date: Fri, 09 Aug 2024 22:21:14 +0000
Message-ID: <330786.rc1712283803@nixpkgs.nixlore.dev>
In-Reply-To: <330786.patch.3621f09038c2@nixpkgs.nixlore.dev>
References: <330786@nixpkgs.nixlore.dev> <330786.patch.3621f09038c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330786#discussion_r1712283803
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/locationsharinglib/default.nix b/pkgs/development/python-modules/locationsharinglib/default.nix
> @@ -1,65 +1,56 @@
> [...]
>      substituteInPlace setup.py \
> -      --replace "tests_require=test_requirements" "tests_require=[]"
> +      --replace-fail "tests_require=test_requirements" "tests_require=[]"
>      substituteInPlace requirements.txt \
> -      --replace "coloredlogs>=15.0.1" "coloredlogs" \
> -      --replace "pytz>=2023.3" "pytz"
> +      --replace-fail "coloredlogs>=15.0.1" "coloredlogs" \
> +      --replace-fail "pytz>=2023.3.post1" "pytz"

Just checking if `pythonRelaxDeps`/`pythonRemoveDeps` might work here?
