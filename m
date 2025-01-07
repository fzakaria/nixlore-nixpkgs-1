From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hatch: skip failing tests
Date: Tue, 07 Jan 2025 18:37:59 +0000
Message-ID: <371743.rc1905894544@nixpkgs.nixlore.dev>
In-Reply-To: <371743.patch.6829fef9d491@nixpkgs.nixlore.dev>
References: <371743@nixpkgs.nixlore.dev> <371743.patch.6829fef9d491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371743#discussion_r1905894544
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hatch/package.nix b/pkgs/by-name/ha/hatch/package.nix
> @@ -74,6 +74,19 @@ python3Packages.buildPythonApplication rec {
> [...]
> +    "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV21::test_license_expression"
> +    "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV22::test_all"
> +    "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV22::test_license_expression"
> +    "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV23::test_all"
> +    "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV23::test_license_expression"
> +    "--deselect=tests/backend/metadata/test_spec.py::TestCoreMetadataV23::test_license_files"
> +    "--deselect=tests/backend/metadata/test_spec.py::TestProjectMetadataFromCoreMetadata::test_license_files"
> +  ];

Forgive my ignorance: what's the reason for needing to specify the flags manually instead of using `disabledTests`?
e.g. ``disabledTests = [ "test_all" "test_license_expression" "test_license_files" ]``

Is your approach just more granular?
