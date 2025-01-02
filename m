From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] desmume: fix build
Date: Thu, 02 Jan 2025 11:52:30 +0000
Message-ID: <370206.patch.5fb7f964a30a@nixpkgs.nixlore.dev>
In-Reply-To: <370206@nixpkgs.nixlore.dev>
References: <370206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370206/commits/5fb7f964a30a89cd43c28e8cd046bcf7b34c2baf
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/desmume/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/de/desmume/package.nix b/pkgs/by-name/de/desmume/package.nix
index 888f9ca3c7f6..286c9dce72a2 100644
--- a/pkgs/by-name/de/desmume/package.nix
+++ b/pkgs/by-name/de/desmume/package.nix
@@ -41,6 +41,12 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/TASEmulators/desmume/commit/24eb5ed95c6cbdaba8b3c63a99e95e899e8a5061.patch";
       hash = "sha256-J3ZRU1tPTl+4/jg0DBo6ro6DTUZkpQCey+QGF2EugCQ=";
     })
+
+    # Fix strdup implicit declaration errors
+    (fetchpatch {
+      url = "https://github.com/TASEmulators/desmume/commit/738298a9e887bf7220fed026cb872a544fd60431.patch?full_index=1";
+      hash = "sha256-JNq++g6olaKsNa1XIs9Zz1YQxAsN3vAuFkykdlrfzaQ=";
+    })
   ];
 
   nativeBuildInputs = [
