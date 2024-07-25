From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsLLVM.llvmPackages_19.compiler-rt
Date: Thu, 25 Jul 2024 06:45:34 +0000
Message-ID: <329838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329838
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Use
```nix
	pkgs = (import nixpkgs {
		system = builtins.currentSystem;

		overlays = [
			(final: super: {
				llvmPackages = super.llvmPackages_git;
			})
		];
	}).pkgsLLVM;
```
(or try building pkgsLLVM.llvmPackages_git.compiler-rt)

### Build log
```
compiler-rt> CMake Error at cmake/Modules/AddCompilerRT.cmake:357 (add_library):
compiler-rt>   Error evaluating generator expression:
compiler-rt>
compiler-rt>     $<TARGET_OBJECTS:RTSanitizerCommon.x86_64>
compiler-rt>
compiler-rt>   Objects of target "RTSanitizerCommon.x86_64" referenced but no such target
compiler-rt>   exists.
compiler-rt> Call Stack (most recent call first):
compiler-rt>   lib/ctx_profile/CMakeLists.txt:25 (add_compiler_rt_runtime)
compiler-rt>
compiler-rt>
compiler-rt> CMake Error at cmake/Modules/AddCompilerRT.cmake:357 (add_library):
compiler-rt>   No SOURCES given to target: clang_rt.ctx_profile-x86_64
compiler-rt> Call Stack (most recent call first):
compiler-rt>   lib/ctx_profile/CMakeLists.txt:25 (add_compiler_rt_runtime)
compiler-rt>
compiler-rt>
compiler-rt> CMake Generate step failed.  Build files cannot be regenerated correctly.
....
```
### Additional context

It seems like useLLVM causes the sanitizers to be disabled, not sure why this is the case as LLVM can rebuild itself with sanitizers enabled (outside of nixpkgs).

See https://github.com/NixOS/nixpkgs/blob/09da1488a3b3bd46ef1150946539b3ee6e738af6/pkgs/development/compilers/llvm/common/compiler-rt/default.nix#L87C1-L88C41

### Notify maintainers

### Metadata

> Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)
```
Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/329838
