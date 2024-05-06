From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.scikit-bio: unbreak, refactor, run tests, adopt
Date: Mon, 06 May 2024 15:50:56 +0000
Message-ID: <309586.rc1591204743@nixpkgs.nixlore.dev>
In-Reply-To: <309586.rc1591177515@nixpkgs.nixlore.dev>
References: <309586@nixpkgs.nixlore.dev> <309586.rc1591177515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309586#discussion_r1591204743
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/biom-format/default.nix b/pkgs/development/python-modules/biom-format/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    rm -r biom
> +  '';
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pytestFlagsArray = [ "biom_tests/tests" ];
> +
> +  disabledTests = [ "test_to_dataframe_is_sparse" ];

Upstream already has a fix for it, fetched it it fetchpatch
