From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.scikit-bio: unbreak, refactor, run tests, adopt
Date: Mon, 06 May 2024 15:27:44 +0000
Message-ID: <309586.rc1591177515@nixpkgs.nixlore.dev>
In-Reply-To: <309586.patch.700b90e60964@nixpkgs.nixlore.dev>
References: <309586@nixpkgs.nixlore.dev> <309586.patch.700b90e60964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309586#discussion_r1591177515
X-GitHub-Login: natsukium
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

Could you explain the reason for disabling the test?
