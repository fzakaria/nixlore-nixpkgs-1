From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: wealthfolio
Date: Tue, 10 Sep 2024 14:41:36 +0000
Message-ID: <341027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341027
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

[Wealthfolio](https://wealthfolio.app/) is a free, open-source desktop application built with Tauri that provides investment tracking with local data storage. It has recently gained significant popularity.

**Metadata**

* homepage URL: https://wealthfolio.app/
* source URL: https://github.com/afadil/wealthfolio
* license: LGPL-3.0
* platforms: linux, darwin, windows

I attempted to package this application, and while it successfully builds, when I launch it, I only see an empty window displaying the message: "Could not connect: Connection refused." Unfortunately, I lack experience in packaging Tauri applications for nixpkgs, so I'm hoping someone with more expertise can assist.


```nix
{
  lib,
  fetchFromGitHub,
  copyDesktopItems,
  libsoup,
  makeDesktopItem,
  openssl,
  pkg-config,
  pnpm,
  rustPlatform,
  webkitgtk,
}:

rustPlatform.buildRustPackage rec {
  pname = "wealthfolio";
  version = "1.0.10";

  src = fetchFromGitHub {
    owner = "afadil";
    repo = "wealthfolio";
    rev = "v${version}";
    hash = "sha256-QYa9kreNjnZjzoxlKlEArNQ6oIkhU2CbA5XQiEQiRLs=";
  };

  cargoHash = "sha256-TBaFl3mm5g0SU5UyKSeWpu0/A639qmt1bnOu2BP8xYc=";

  sourceRoot = "${src.name}/src-tauri";

  pnpmDeps = pnpm.fetchDeps {
    inherit pname version src;
    hash = "sha256-VqTMcQUdhJP8ByYkDIW+GTB04XPxJrI5T29+LWY/Hh0=";
  };

  postPatch = ''
    substituteInPlace tauri.conf.json \
      --replace-fail '"distDir": "../dist"' '"distDir": "${pnpmDeps}"' \
      --replace-fail '"beforeBuildCommand": "pnpm build",' '"beforeBuildCommand": "",'
  '';

  nativeBuildInputs = [
    copyDesktopItems
    pkg-config
  ];

  buildInputs = [
    libsoup
    openssl
    webkitgtk
  ];

  postInstall = ''
    mv $out/bin/wealthfolio-app $out/bin/wealthfolio
    install -Dm644 icons/128x128.png $out/share/icons/hicolor/128x128/apps/wealthfolio.png
  '';

  desktopItems = [
    (makeDesktopItem {
      name = "wealthfolio";
      exec = "wealthfolio";
      icon = "wealthfolio";
      desktopName = "Wealthfolio";
      comment = meta.description;
      categories = [ "Office" "Finance" ];
      terminal = false;
    })
  ];

  meta = {
   description = "A Beautiful Private and Secure Desktop Investment Tracking Application";
    homepage = "https://wealthfolio.app/";
    license = lib.licenses.lgpl3;
    mainProgram = "wealthfolio";
    maintainers = with lib.maintainers; [ kilianar ];
    platforms = lib.platforms.linux;
  };
}

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341027
