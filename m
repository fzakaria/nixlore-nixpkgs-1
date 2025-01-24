From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hatch: skip more hatch test failures on darwin
Date: Fri, 24 Jan 2025 08:27:27 +0000
Message-ID: <375934.rc1928313869@nixpkgs.nixlore.dev>
In-Reply-To: <375934.patch.a0b581b98526@nixpkgs.nixlore.dev>
References: <375934@nixpkgs.nixlore.dev> <375934.patch.a0b581b98526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375934#discussion_r1928313869
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hatch/package.nix b/pkgs/by-name/ha/hatch/package.nix
> @@ -74,18 +74,33 @@ python3Packages.buildPythonApplication rec {
> [...]
> +      "--deselect=tests/cli/run/test_run.py::test_sync_project_dependencies"
> +      "--deselect=tests/cli/run/test_run.py::test_sync_project_features"
> +      "--deselect=tests/cli/run/test_run.py::test_dependency_hash_checking"
> +      "--deselect=tests/cli/env/test_create.py::test_sync_dependencies_uv"
> +      "--deselect=tests/cli/env/test_create.py::test_sync_dependencies_pip"
> +      "--deselect=tests/cli/run/test_run.py::TestScriptRunner::test_dependencies"
> +      "--deselect=tests/cli/run/test_run.py::TestScriptRunner::test_dependencies_from_tool_config"
> +      "--deselect=tests/cli/project/test_metadata.py::TestBuildDependenciesMissing::test_no_compatibility_check_if_exists"

It could be nice to have those sorted.
