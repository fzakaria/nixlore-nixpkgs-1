From: "lockshaw" <lockshaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Invalid include path with rapidcheck+cmake
Date: Sat, 16 Mar 2024 06:07:27 +0000
Message-ID: <296348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296348
X-GitHub-Login: lockshaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Along the lines of https://discourse.nixos.org/t/could-weve-implemented-multi-output-packages-better/6597/6, the cmake configuration for the rapidcheck package (`share/rapidcheck/cmake/rapidcheckConfig.cmake`) expects the `include` directory to exist, but it is instead in the `dev` output which is located at a different path, yielding the resulting error message:

```
CMake Error in lib/utils/rapidcheck_extra/CMakeLists.txt:
  Imported target "rapidcheck" includes non-existent path

    "/nix/store/rcb38jkml5gdpq8jag4y8k2nxia4p8ql-rapidcheck-unstable-2023-12-14/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.
```

I attempted the fix recommended by @jtojnar in https://github.com/jtojnar/cmake-snips in https://github.com/lockshaw/rapidcheck/commit/7f82845ac2b10fa854c739ce2af4497cd8604387 (definitely possible my attempted fix is incorrect, it was blind guesswork based on the previous `fmt` PR), but when I try to build the new package locally to test the fix I encounter the following error:
```
error: cycle detected in build of '/nix/store/zp52hb15lr07hi4aii7wsychwhrsl71z-rapidcheck-unstable-2023-12-14-patched.drv' in the references of output 'dev' from output 'out'
```

### Steps To Reproduce

See https://github.com/lockshaw/rapidcheck-issue for a minimal example (also contains a workaround that provides the expected behavior)

### Notify maintainers

@Ericson2314 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.78, NixOS, 24.05 (Uakari), 24.05.20240218.b98a4e1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296348
