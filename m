From: "ablearthy" <ablearthy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_vscode-extensions.ms-dotnettools.csharp:_1.?= =?utf-8?q?25.x_=E2=86=92_2.x?=
Date: Sun, 21 Jan 2024 00:44:31 +0000
Message-ID: <270507.c1902464341@nixpkgs.nixlore.dev>
In-Reply-To: <270507@nixpkgs.nixlore.dev>
References: <270507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270507#issuecomment-1902464341
X-GitHub-Login: ablearthy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works on my machine (**note**: `mktplcRef.arch` is required, otherwise by default it downloads extension for arm64):
```nix
(pkgs.vscode-utils.buildVscodeMarketplaceExtension {
  mktplcRef = {
    name = "csharp";
    publisher = "ms-dotnettools";
    version = "2.15.30";
    sha256 = "sha256-i5shbpjp0e0qUIG6FLPu1mIN0DD2+zdCq/nZa49v5iI=";
    arch = "linux-x64";
  };

  postPatch = ''
    sed -i -E -e 's_uname -m_${pkgs.coreutils}/bin/uname -m_g' "$PWD/dist/extension.js"
  
    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
      --set-rpath "${lib.makeLibraryPath [ pkgs.stdenv.cc.cc ]}:\$ORIGIN" \
      "./.roslyn/Microsoft.CodeAnalysis.LanguageServer"
  '';
})
```
