From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ledger-agent: add `lib.platforms.linux`
Date: Sat, 03 May 2025 12:04:47 +0000
Message-ID: <403902.patch.e54b3f11e215@nixpkgs.nixlore.dev>
In-Reply-To: <403902@nixpkgs.nixlore.dev>
References: <403902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403902/commits/e54b3f11e215c4cd78bff324fa58347d3a825d83
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ledger-agent requires `python3Packages.bleak` to build, which isn't
available on Darwin
---
 pkgs/development/python-modules/ledger-agent/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/ledger-agent/default.nix b/pkgs/development/python-modules/ledger-agent/default.nix
index e514260a8a34..553dbc92bcfe 100644
--- a/pkgs/development/python-modules/ledger-agent/default.nix
+++ b/pkgs/development/python-modules/ledger-agent/default.nix
@@ -38,5 +38,6 @@ buildPythonPackage rec {
       np
       mmahut
     ];
+    platforms = lib.platforms.linux;
   };
 }
