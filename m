From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hatch
Date: Sat, 28 Dec 2024 11:12:07 +0000
Message-ID: <366359.c2564298783@nixpkgs.nixlore.dev>
In-Reply-To: <366359@nixpkgs.nixlore.dev>
References: <366359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366359#issuecomment-2564298783
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I am able to recreate this on nixos-unstable on nixos
> 
> I'm also getting a build (pytestCheckPhase) error (on nixos x86_64-linux), since `github:nixos/nixpkgs/634fd46801442d760e09493a794c4f15db2d0cbb`. End of build log says a bunch of tests, separate from the above, failed:
> 
> ```
> =========================== short test summary info ============================
> FAILED tests/backend/builders/test_sdist.py::TestBuildStandard::test_include_project_file - AssertionError: my_app-0.0.1/PKG-INFO
> FAILED tests/backend/builders/test_sdist.py::TestBuildStandard::test_project_file_always_included - AssertionError: my_app-0.0.1/PKG-INFO
> FAILED tests/backend/builders/test_sdist.py::TestBuildStandard::test_config_file_always_included - AssertionError: my_app-0.0.1/PKG-INFO
> FAILED tests/backend/builders/test_sdist.py::TestBuildStandard::test_include_readme - AssertionError: my_app-0.0.1/PKG-INFO
> FAILED tests/backend/metadata/test_spec.py::TestCoreMetadataV23::test_all[construct_metadata_file_2_3] - AssertionError: assert 'Metadata-Ver...est content\n' == 'Metadata-Ver...es...
> FAILED tests/backend/builders/test_sdist.py::TestBuildStandard::test_readme_always_included - AssertionError: my_app-0.0.1/PKG-INFO
> FAILED tests/backend/builders/test_sdist.py::TestBuildStandard::test_include_license_files - AssertionError: my_app-0.0.1/PKG-INFO
> FAILED tests/backend/builders/test_sdist.py::TestBuildStandard::test_license_files_always_included - AssertionError: my_app-0.0.1/PKG-INFO
> FAILED tests/backend/builders/test_sdist.py::TestBuildStandard::test_no_strict_naming - AssertionError: My.App-0.0.1/PKG-INFO
> FAILED tests/backend/metadata/test_spec.py::TestProjectMetadataFromCoreMetadata::test_license_files - AssertionError: assert {'license-fil...ion': '0.1.0'} == {'license-fil...io...
> FAILED tests/backend/builders/test_wheel.py::TestBuildStandard::test_explicit_selection_with_src_layout - AssertionError: my_app-0.0.1.dist-info/METADATA
> FAILED tests/backend/builders/test_wheel.py::TestBuildStandard::test_single_module - AssertionError: my_app-0.0.1.dist-info/METADATA
> FAILED tests/backend/metadata/test_spec.py::TestCoreMetadataV23::test_license_expression[construct_metadata_file_2_3] - AssertionError: assert 'Metadata-Ver...sion: 0.1.0\n' == 'Metadata-Ver... A...
> FAILED tests/backend/metadata/test_spec.py::TestCoreMetadataV23::test_license_files[construct_metadata_file_2_3] - AssertionError: assert 'Metadata-Ver...sion: 0.1.0\n' == 'Metadata-Ver...SE...
> FAILED tests/backend/builders/test_wheel.py::TestBuildStandard::test_no_strict_naming - AssertionError: My.App-0.0.1.dist-info/METADATA
> ERROR tests/backend/licenses/test_parse.py
> ERROR tests/backend/licenses/test_supported.py
> ============ 15 failed, 1474 passed, 116 skipped, 2 errors in 6.81s ============
> ```

which hatch version is this? there is a new version on master since some hours ago
