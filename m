From: "ablearthy" <ablearthy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: vscode extension ms-dotnettools.csdevkit
Date: Sun, 21 Jan 2024 02:32:15 +0000
Message-ID: <270423.c1902482401@nixpkgs.nixlore.dev>
In-Reply-To: <270423@nixpkgs.nixlore.dev>
References: <270423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270423#issuecomment-1902482401
X-GitHub-Login: ablearthy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems, it works:

  Code
```nix
(pkgs.vscode-utils.buildVscodeMarketplaceExtension {
  mktplcRef = {
    name = "vscode-dotnet-runtime";
    publisher = "ms-dotnettools";
    version = "2.0.0";
    sha256 = "sha256-oTeVskg9yfohlBW4GhgQj3TsweUoZ6WuxmntsispxOo=";
  };
  postPatch = ''
    chmod +x "$PWD/dist/install scripts/dotnet-install.sh"
  '';
})

(pkgs.vscode-utils.buildVscodeMarketplaceExtension {
  mktplcRef = {
    name = "csdevkit";
    publisher = "ms-dotnettools";
    version = "1.3.4";
    sha256 = "sha256-36lL754/kRwlnMXRiiTvHM80oWPR3MW5GBUCdHpefFc=";
    arch = "linux-x64";
  };

  sourceRoot = "./extension";

  postPatch = with pkgs; ''
    patchelf_add_icu_as_needed() {
      declare elf="''${1?}"
      declare icu_major_v="${ lib.head (lib.splitVersion (lib.getVersion icu.name)) }"
      for icu_lib in icui18n icuuc icudata; do
        patchelf --add-needed "lib''${icu_lib}.so.$icu_major_v" "$elf"
      done
    }
    patchelf_common() {
      declare elf="''${1?}"

      chmod +x "$elf"
      patchelf_add_icu_as_needed "$elf"
      patchelf --add-needed "libssl.so" "$elf"
      patchelf --add-needed "libz.so.1" "$elf"
      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
        --set-rpath "${lib.makeLibraryPath [ stdenv.cc.cc openssl zlib icu.out ]}:\$ORIGIN" \
        "$elf"
    }

    sed -i -E -e 's/(e.extensionPath,"cache")/require("os").homedir(),".cache","Microsoft", "csdevkit","cache"/g' "$PWD/dist/extension.js"
    sed -i -E -e 's/o\.chmod/console.log/g' "$PWD/dist/extension.js"

    patchelf_common ./components/vs-green-server/platforms/linux-x64/node_modules/@microsoft/visualstudio-server.linux-x64/Microsoft.VisualStudio.Code.Server
    patchelf_common ./components/vs-green-server/platforms/linux-x64/node_modules/@microsoft/servicehub-controller-net60.linux-x64/Microsoft.ServiceHub.Controller
    patchelf_common ./components/vs-green-server/platforms/linux-x64/node_modules/@microsoft/visualstudio-code-servicehost.linux-x64/Microsoft.VisualStudio.Code.ServiceHost
    patchelf_common ./components/vs-green-server/platforms/linux-x64/node_modules/@microsoft/visualstudio-reliability-monitor.linux-x64/Microsoft.VisualStudio.Reliability.Monitor
  '';
})
 ```
### `ms-dotnettools.vscode-dotnet-runtime`
Make `dotnet-install.sh` script executable.

### `ms-dotnettools.csdevkit`
1. Specify `arch`.
2. Use `extension` folder (since in archive there are multiple folders).
3. Patch binaries as in [ms-dotnettools.csharp/default.nix](https://github.com/NixOS/nixpkgs/blob/4253fc8bf181a62c7f2328e7fc71bcaa8bbbd613/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csharp/default.nix): add `libstdc++.so`, `icu`, `openssl`, `zlib` and make it executable.
4. Change cache folder from `extensionPath/cache` (read-only) to `$HOME/.cache/Microsoft/csdevkit/cache` (maybe, the path should be changed to tmp directory).
5. On startup the extension sets changes permissions of executables that are already patched, so, just suppress errors.
