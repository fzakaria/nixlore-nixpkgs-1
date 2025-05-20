From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deepsecrets: mark as broekn on darwin
Date: Tue, 20 May 2025 06:41:06 +0000
Message-ID: <408966.patch.d4d2192aafa7@nixpkgs.nixlore.dev>
In-Reply-To: <408966@nixpkgs.nixlore.dev>
References: <408966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408966/commits/d4d2192aafa7d72ea683bb20b5749148e2019456
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 075f82fe32291acc1d434152f094478dd83f4d2e)
---
 pkgs/tools/security/deepsecrets/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/security/deepsecrets/default.nix b/pkgs/tools/security/deepsecrets/default.nix
index d0a7813e2eba..7936c303b7e0 100644
--- a/pkgs/tools/security/deepsecrets/default.nix
+++ b/pkgs/tools/security/deepsecrets/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   python3,
   fetchFromGitHub,
 }:
@@ -52,5 +53,6 @@ python3.pkgs.buildPythonApplication rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "deepsecrets";
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
