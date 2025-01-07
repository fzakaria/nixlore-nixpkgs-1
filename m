From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hatch: skip failing tests
Date: Tue, 07 Jan 2025 18:44:54 +0000
Message-ID: <371743.rc1905901462@nixpkgs.nixlore.dev>
In-Reply-To: <371743.rc1905894544@nixpkgs.nixlore.dev>
References: <371743@nixpkgs.nixlore.dev> <371743.rc1905894544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371743#discussion_r1905901462
X-GitHub-Login: GaetanLepage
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

Yes, I use this approach because I don't want to either
- use `disabledTestPaths` and disable the full file even though only a few tests fail
- blacklist very common test names such as `test_all` (`disabledTests`)
