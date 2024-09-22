From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.lockfile: Remove usage of nose; modernize
Date: Sun, 22 Sep 2024 17:34:56 +0000
Message-ID: <343765.rc1770600296@nixpkgs.nixlore.dev>
In-Reply-To: <343765.patch.16460dea9802@nixpkgs.nixlore.dev>
References: <343765@nixpkgs.nixlore.dev> <343765.patch.16460dea9802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343765#discussion_r1770600296
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lockfile/default.nix b/pkgs/development/python-modules/lockfile/default.nix
> @@ -14,25 +14,28 @@ buildPythonPackage rec {
> [...]
>    };
>  
> +  # The __init__ method doesn't do anything relevant as far as I can tell
> +  # So we disable it, since it also makes pytest fail.
> +  postPatch = ''
> +    substituteInPlace test/compliancetest.py \
> +      --replace-fail "def setup" "def setUp" \
> +      --replace-fail "def teardown" "def tearDown" \

I think it would be best to use `setup_method` and `teardown_method` here. Since `substituteInPlace` won’t be able to handle the `saved_class` stuff, maybe you could use a patch file here?
