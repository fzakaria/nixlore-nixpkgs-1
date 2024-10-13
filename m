From: "yukna" <49450747+yadobler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove icon in package.nix
Date: Sun, 13 Oct 2024 10:24:40 +0000
Message-ID: <348232.patch.40313ee209eb@nixpkgs.nixlore.dev>
In-Reply-To: <348232@nixpkgs.nixlore.dev>
References: <348232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348232/commits/40313ee209eb9e02cf4f6451f8a37456f9417d0d
X-GitHub-Login: yadobler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "icon_free.png" that this derivative tries to pull for the shortcut icon keeps changing, causing different SHA values.

```
error: hash mismatch in fixed-output derivation '/nix/store/XXX-icon_free.png.drv':
         specified: sha256-widkv2VGh+eOauUK/6Sz/e2auCNFAsc8n9z0fdrSnW0=
            got:    sha256-oK++vjT4W+XsutWfR0hJeTxqoy4cdEqHBKEdZX2ylUI=
```

```
error: hash mismatch in fixed-output derivation '/nix/store/0pk9h8vvqxr4lcv6whnsgncdfdq6bjsp-icon_free.png.drv':
         specified: sha256-widkv2VGh+eOauUK/6Sz/e2auCNFAsc8n9z0fdrSnW0=
            got:    sha256-2PTGTOqYPyufIoosf3jmbJRrlpDJj+O1f593ZtN3spc=
```

I removed the fetching of the icon temporarily, but perhaps a better source can be used. Might be related to caching?
---
 pkgs/by-name/id/ida-free/package.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/by-name/id/ida-free/package.nix b/pkgs/by-name/id/ida-free/package.nix
index 594163049b3a..12e5879ce487 100644
--- a/pkgs/by-name/id/ida-free/package.nix
+++ b/pkgs/by-name/id/ida-free/package.nix
@@ -34,18 +34,9 @@ stdenv.mkDerivation rec {
     inherit (srcs.${stdenv.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}")) urls sha256;
   };
 
-  icon = fetchurl {
-    urls = [
-      "https://www.hex-rays.com/products/ida/news/8_1/images/icon_free.png"
-      "https://web.archive.org/web/20221105181231if_/https://hex-rays.com/products/ida/news/8_1/images/icon_free.png"
-    ];
-    hash = "sha256-widkv2VGh+eOauUK/6Sz/e2auCNFAsc8n9z0fdrSnW0=";
-  };
-
   desktopItem = makeDesktopItem {
     name = "ida-free";
     exec = "ida64";
-    icon = icon;
     comment = meta.description;
     desktopName = "IDA Free";
     genericName = "Interactive Disassembler";
