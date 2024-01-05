From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-extensions.vadimcn.vscode-lldb: broken on m1 mac
Date: Fri, 05 Jan 2024 18:29:04 +0000
Message-ID: <278980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278980
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
vscode-lldb does not build on my m1 mbp.

### Steps To Reproduce
Steps to reproduce the behavior:
```
nix run nixpkgs#legacyPackages.aarch64-darwin.vscode-extensions.vadimcn.vscode-lldb
```

Note: this is on nixpkgs master (hash 7632cf76bcbe5817d54eaefaf1711ec2d7080615)

For me this returns:
```
error: builder for '/nix/store/6rsngfv365qf6zmqsmigs456hiwh3cf0-vscode-lldb-adapter-1.10.0.drv' failed with exit code 101;
       last 10 log lines:
       >             "lldb::SBInstructionList::GetInstructionAtIndex(unsigned int)", referenced from:
       >                 ___cpp_closure_6565914844347871446 in liblldb-2da029209bc7668f.rlib(c8dd9c712023b3f8-cpp_closures.o)
       >             "lldb::SBBreakpoint::GetLocationAtIndex(unsigned int)", referenced from:
       >                 ___cpp_closure_5306796064114665451 in liblldb-2da029209bc7668f.rlib(c8dd9c712023b3f8-cpp_closures.o)
       >           ld: symbol(s) not found for architecture arm64
       >           clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
       >
       >
       > warning: `codelldb` (lib) generated 1 warning
       > error: could not compile `codelldb` (lib) due to previous error; 1 warning emitted
       For full logs, run 'nix log /nix/store/6rsngfv365qf6zmqsmigs456hiwh3cf0-vscode-lldb-adapter-1.10.0.drv'.
error: 1 dependencies of derivation '/nix/store/fir9nknh4x0dgcn95f0dama1yb3zh50r-vscode-extension-vadimcn-vscode-lldb-1.10.0.drv' failed to build
```

### Expected behavior
The package to build.


### Notify maintainers

@nigelgbanks

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278980
