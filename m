From: "apoelstra" <apoelstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: warcio fails to build on latest unstable
Date: Sat, 15 Feb 2025 00:35:48 +0000
Message-ID: <382174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382174
X-GitHub-Login: apoelstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-repl> (import <nixpkgs> {}).python3Packages.warcio
«derivation /nix/store/1jpdcq2kicxwy028by8m8lhj8855k0bl-python3.12-warcio-1.7.5.drv»
```
```
$nix-build /nix/store/1jpdcq2kicxwy028by8m8lhj8855k0bl-python3.12-warcio-1.7.5.drv
error: builder for '/nix/store/1jpdcq2kicxwy028by8m8lhj8855k0bl-python3.12-warcio-1.7.5.drv' failed with exit code 4;
       last 25 log lines:
       > checking for references to /build/ in /nix/store/z19b9jnvjaxfh7my83agm44bmgj151df-python3.12-warcio-1.7.5...
       > patching script interpreter paths in /nix/store/z19b9jnvjaxfh7my83agm44bmgj151df-python3.12-warcio-1.7.5
       > stripping (with command strip and flags -S -p) in  /nix/store/z19b9jnvjaxfh7my83agm44bmgj151df-python3.12-warcio-1.7.5/lib /nix/store/z19b9jnvjaxfh7my83agm44bmgj151df-python3.12-warcio-1.7.5/bin
       > shrinking RPATHs of ELF executables and libraries in /nix/store/gxfdmxp85qi2wbc56ni9w51s32mrazdc-python3.12-warcio-1.7.5-dist
       > checking for references to /build/ in /nix/store/gxfdmxp85qi2wbc56ni9w51s32mrazdc-python3.12-warcio-1.7.5-dist...
       > patching script interpreter paths in /nix/store/gxfdmxp85qi2wbc56ni9w51s32mrazdc-python3.12-warcio-1.7.5-dist
       > Rewriting #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8/bin/python3.12 to #!/nix/store/0l539chjmcq5kdd43j6dgdjky4sjl7hl-python3-3.12.8
       > wrapping `/nix/store/z19b9jnvjaxfh7my83agm44bmgj151df-python3.12-warcio-1.7.5/bin/warcio'...
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: warcio
       > Running phase: pytestCheckPhase
       > Executing pytestCheckPhase
       > pytest flags: -m pytest -k not\ test_get_cache_to_file --offline
       > ERROR: usage: __main__.py [options] [file_or_dir] [file_or_dir] [...]
       > __main__.py: error: unrecognized arguments: --cov --offline
       >   inifile: /build/source/pytest.ini
       >   rootdir: /build/source
       >
       For full logs, run 'nix log /nix/store/1jpdcq2kicxwy028by8m8lhj8855k0bl-python3.12-warcio-1.7.5.drv'.
```
I'm not sure when this started since I'm unsure how to bisect nixos-unstable to a specific version, but this is happening as of today 2025-02-15.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/382174
