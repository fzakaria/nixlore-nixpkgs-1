From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@telecom-paris.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rocqPackages.vsrocq-language-server: simplify expression
Date: Fri, 11 Dec 2026 22:11:10 +0000
Message-ID: <601052.patch.02f12f9e362c@nixpkgs.nixlore.dev>
In-Reply-To: <601052@nixpkgs.nixlore.dev>
References: <601052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601052/commits/02f12f9e362c2e2ecb81752c5da6d1171abff5e5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 35e4d8b567eb15507a5e186240ebfecce6f38f94)
---
 .../rocq-modules/vsrocq-language-server/default.nix         | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/rocq-modules/vsrocq-language-server/default.nix b/pkgs/development/rocq-modules/vsrocq-language-server/default.nix
index 8818677795b6..c0499a3688c3 100644
--- a/pkgs/development/rocq-modules/vsrocq-language-server/default.nix
+++ b/pkgs/development/rocq-modules/vsrocq-language-server/default.nix
@@ -25,14 +25,12 @@ let
     repo = "vsrocq";
   };
   fetch = metaFetch {
-    release."2.3.0".rev = "v2.3.0";
     release."2.3.0".sha256 = "sha256-BZLxcCmSGFf04eUmlJXnyxmg4hTwpFaPaIik4VD444M=";
-    release."2.3.3".rev = "v2.3.3";
     release."2.3.3".sha256 = "sha256-wgn28wqWhZS4UOLUblkgXQISgLV+XdSIIEMx9uMT/ig=";
-    release."2.3.4".rev = "v2.3.4";
     release."2.3.4".sha256 = "sha256-v1hQjE8U1o2VYOlUjH0seIsNG+NrMNZ8ixt4bQNyGvI=";
-    release."2.4.3".rev = "v2.4.3";
     release."2.4.3".sha256 = "sha256-R/fpTiYZ9uvtKQcWD4jwUZPvUrcdvHc/wpoTrdkEQoQ=";
+    releaseRev = v: "v${v}";
+
     inherit location;
   };
   fetched = fetch (if version != null then version else defaultVersion);
