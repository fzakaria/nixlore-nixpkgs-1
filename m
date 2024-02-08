From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt6: 6.6.2 -> 6.7.0-rc2
Date: Thu, 08 Feb 2024 12:57:41 +0000
Message-ID: <276817.c1934072405@nixpkgs.nixlore.dev>
In-Reply-To: <276817@nixpkgs.nixlore.dev>
References: <276817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276817#issuecomment-1934072405
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

current darwin failure:
```
       > /nix/store/jsp1mr96vg2ahbyga8kk947zn3mpkhaa-qtdeclarative-6.7.0-beta2/.build/qtdeclarative-everywhere-src-6.7.0-beta2/src/qml/qml/qqmlglobal.cpp:613:24: error: aligned allocation function of type 'void *(std::size_t, std::align_val_t)' is only available on macOS 10.13 or newer
       >                      ? operator new(metaType.sizeOf(), std::align_val_t(align))
       >                        ^
       > /nix/store/jsp1mr96vg2ahbyga8kk947zn3mpkhaa-qtdeclarative-6.7.0-beta2/.build/qtdeclarative-everywhere-src-6.7.0-beta2/src/qml/qml/qqmlglobal.cpp:613:24: note: if you supply your own aligned allocation functions, use -faligned-allocation to silence this diagnostic
       > 1 error generated.
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/cmizqrkf1ncs5nkisa00hnp6df21f741-qtdeclarative-6.7.0-beta2.drv'.
```
