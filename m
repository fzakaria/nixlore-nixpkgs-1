From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] py-spy: set platforms, mark as broken for aarch64
Date: Mon, 24 Mar 2025 19:36:17 +0000
Message-ID: <392835.patch.1f7c07318fc0@nixpkgs.nixlore.dev>
In-Reply-To: <392835@nixpkgs.nixlore.dev>
References: <392835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392835/commits/1f7c07318fc0c575cc80bd3afbf67bfc547c4794
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aarch64 support is blocked on https://github.com/benfred/py-spy/pull/330,
the build currently fails there. Mark it as such.
---
 pkgs/development/tools/py-spy/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/py-spy/default.nix b/pkgs/development/tools/py-spy/default.nix
index 9f03149f887b..29569575797b 100644
--- a/pkgs/development/tools/py-spy/default.nix
+++ b/pkgs/development/tools/py-spy/default.nix
@@ -44,5 +44,8 @@ rustPlatform.buildRustPackage rec {
     changelog = "https://github.com/benfred/py-spy/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ lnl7 ];
+    platforms = lib.platforms.linux;
+    # https://github.com/benfred/py-spy/pull/330
+    broken = stdenv.hostPlatform.isAarch64;
   };
 }
