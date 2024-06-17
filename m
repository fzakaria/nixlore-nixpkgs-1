From: "markjoshwel" <markjoshwel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hatch
Date: Mon, 17 Jun 2024 19:47:07 +0000
Message-ID: <308121.c2174297205@nixpkgs.nixlore.dev>
In-Reply-To: <308121@nixpkgs.nixlore.dev>
References: <308121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308121#issuecomment-2174297205
X-GitHub-Login: markjoshwel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same thing here, using a flake:
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      with pkgs; {
        devShells.default = mkShellNoCC {
          nativeBuildInputs =
            [ python3 hatch ];
        };
      }
    );
}
```
```
$ nix develop
error: builder for '/nix/store/5vblzsn1783dnljvzrvm816iy0gn61ad-hatch-1.9.7.drv' failed with exit code 1;
       last 10 log lines:
       > E               TypeError: mock_backend_process_output.<locals>.<lambda>() got an unexpected keyword argument 'always'
       >
       > /nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/python3.11/unittest/mock.py:1189: TypeError
       > =========================== short test summary info ============================
       > FAILED tests/cli/project/test_metadata.py::TestBuildDependenciesMissing::test_field_readme - TypeError: mock_backend_process_output.<locals>.<lambda>() got an unexpecte...
       > FAILED tests/cli/project/test_metadata.py::TestBuildDependenciesMissing::test_field_string - TypeError: mock_backend_process_output.<locals>.<lambda>() got an unexpecte...
       > FAILED tests/cli/project/test_metadata.py::TestBuildDependenciesMissing::test_field_complex - TypeError: mock_backend_process_output.<locals>.<lambda>() got an unexpecte...
       > FAILED tests/cli/project/test_metadata.py::TestBuildDependenciesMissing::test_plugin_dependencies_unmet - TypeError: mock_backend_process_output.<locals>.<lambda>() got an unexpecte...
       > ================= 4 failed, 1370 passed, 85 skipped in 12.80s ==================
       > /nix/store/d3dzfy4amjl826fb8j00qp1d9887h7hm-stdenv-linux/setup: line 1579: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/5vblzsn1783dnljvzrvm816iy0gn61ad-hatch-1.9.7.drv'.
error: 1 dependencies of derivation '/nix/store/p85szq4k70hvgwvskq751ljhla1bcwxg-nix-shell-env.drv' failed to build
```
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.153.1-microsoft-standard-WSL2, NixOS, 23.11 (Tapir), 23.11.4575.526d051b128b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-wsl"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
