From: "nadevko" <nadevko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sourcekit-lsp` crashes when opening `.swift` files in VSCode
Date: Mon, 07 Oct 2024 10:37:15 +0000
Message-ID: <331943.c2396553078@nixpkgs.nixlore.dev>
In-Reply-To: <331943@nixpkgs.nixlore.dev>
References: <331943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331943#issuecomment-2396553078
X-GitHub-Login: nadevko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same error.

> Aug 3

Do you find any way to fix it?

`shell.nix` of project
```nix
{
  pkgs ? import <nixpkgs> { },
}:
with pkgs;
mkShell.override { inherit (swiftPackages) stdenv; } rec {
  vscode-settings = writeText "settings.json" (
    builtins.toJSON {
      "swift.path" = "${swiftPackages.swift-unwrapped}/bin";
      "swift.sourcekit-lsp.serverPath" = "${sourcekit-lsp}/bin/sourcekit-lsp";
      "lldb.library" = "${swiftPackages.swift-unwrapped}/lib/liblldb.so";
      "lldb.launch.expressions" = "native";
    }
  );

  packages = [
    swift
    swiftpm
    swift-corelibs-libdispatch
    swiftPackages.Foundation
    swiftPackages.Dispatch
  ];

  shellHook = ''
    LD_LIBRARY_PATH+=":${swift-corelibs-libdispatch}/lib";
    mkdir .vscode &>/dev/null
    cp --force ${vscode-settings} .vscode/settings.json
  '';
}
```
SourceKit Language Server logs from sswg.swift-lang VSCode extension (I use Codium)
```
2024-10-07 12:51:30.019 sourcekit-lsp[9338:3e0006c0] Could not determine host OS. Falling back to using '.so' as dynamic library extension
2024-10-07 12:51:30.019 sourcekit-lsp[9338:3e0006c0] Could not determine host OS. Falling back to using '.so' as dynamic library extension
2024-10-07 12:51:30.019 sourcekit-lsp[9338:3e0006c0] Could not determine host OS. Falling back to using '.so' as dynamic library extension
2024-10-07 12:51:30.020 sourcekit-lsp[9338:3e0006c0] Could not determine host OS. Falling back to using '.so' as dynamic library extension
2024-10-07 12:51:30.020 sourcekit-lsp[9338:3e0006c0] Could not determine host OS. Falling back to using '.so' as dynamic library extension
2024-10-07 12:51:30.020 sourcekit-lsp[9338:3e0006c0] Could not determine host OS. Falling back to using '.so' as dynamic library extension
2024-10-07 12:51:30.020 sourcekit-lsp[9338:3e0006c0] Could not determine host OS. Falling back to using '.so' as dynamic library extension
2024-10-07 12:51:30.020 sourcekit-lsp[9338:3e0006c0] Could not determine host OS. Falling back to using '.so' as dynamic library extension
2024-10-07 12:51:30.020 sourcekit-lsp[9338:3e0006c0] Could not determine host OS. Falling back to using '.so' as dynamic library extension
2024-10-07 12:51:30.020 sourcekit-lsp[9338:3e0006c0] Could not determine host OS. Falling back to using '.so' as dynamic library extension
2024-10-07 12:51:30.020 sourcekit-lsp[9338:3e0006c0] Could not determine host OS. Falling back to using '.so' as dynamic library extension
2024-10-07 12:51:30.020 sourcekit-lsp[9338:3e0006c0] Could not determine host OS. Falling back to using '.so' as dynamic library extension
2024-10-07 12:51:30.021 sourcekit-lsp[9338:3e0006c0] Could not determine host OS. Falling back to using '.so' as dynamic library extension
2024-10-07 12:51:30.021 sourcekit-lsp[9338:3e0006c0] Could not determine host OS. Falling back to using '.so' as dynamic library extension
2024-10-07 12:51:30.193 sourcekit-lsp[9338:3e0006c0] [error]: Invalid manifest (compiled with: ["/nix/store/rh4jimyaclrhh04j0656a8gkxqsgk2k1-swift-5.8/bin/swiftc", "-vfsoverlay", "/tmp/TemporaryDirectory.SLww15/vfs.yaml", "-L", "/nix/store/rh4jimyaclrhh04j0656a8gkxqsgk2k1-swift-5.8/lib/swift/pm/ManifestAPI", "-lPackageDescription", "-Xlinker", "-rpath", "-Xlinker", "/nix/store/rh4jimyaclrhh04j0656a8gkxqsgk2k1-swift-5.8/lib/swift/pm/ManifestAPI", "-swift-version", "5", "-I", "/nix/store/rh4jimyaclrhh04j0656a8gkxqsgk2k1-swift-5.8/lib/swift/pm/ManifestAPI", "-package-description-version", "5.8.0", "/home/nadevko/example/Package.swift", "-o", "/tmp/TemporaryDirectory.uYSWUf/example-manifest"])
<unknown>:0: warning: glibc not found for 'x86_64-pc-linux-gnu'; C stdlib may be unavailable
<unknown>:0: error: could not find module '_Concurrency' for target 'x86_64-pc-linux-gnu'; found: x86_64-unknown-linux-gnu, at: /nix/store/szbmx8gzg6fi977jbr5v3lg12b4j2x4v-swift-5.8-lib/lib/swift/linux/_Concurrency.swiftmodule
2024-10-07 12:51:30.194 sourcekit-lsp[9338:3e0006c0] failed to create SwiftPMWorkspace at /home/nadevko/example: the package does not contain a buildable target
2024-10-07 12:51:49.904 sourcekit-lsp[9338:360006c0] failed to start language service open("/nix/store/rh4jimyaclrhh04j0656a8gkxqsgk2k1-swift-5.8/lib/libsourcekitdInProc.so: undefined symbol: _Z13OStream_write14BridgedOStreamN4llvm9StringRefE")
[Info  - 12:59:32 PM] Connection to server got closed. Server will restart.
true
[Error - 12:59:32 PM] Server process exited with signal SIGILL.
```
