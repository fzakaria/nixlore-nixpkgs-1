From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: 257.5 -> 257.6
Date: Fri, 30 May 2025 17:22:42 +0000
Message-ID: <412424.patch.7379d83cd2be@nixpkgs.nixlore.dev>
In-Reply-To: <412424@nixpkgs.nixlore.dev>
References: <412424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412424/commits/7379d83cd2be95f3612c8615aff31b5a445d9050
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/systemd/systemd/compare/v257.5...v257.6

Contains fixes for CVE-2025-4598 [1]:
https://github.com/systemd/systemd/commit/aea6a631bca93e8b04a11aaced694f25f4da155e
https://github.com/systemd/systemd/commit/c58a8a6ec9817275bb4babaa2c08e0e35090d4e3
https://github.com/systemd/systemd/commit/101058955eb41023e0dba5766f6bfb190ebbb4f6
https://github.com/systemd/systemd/commit/4c424072b3cc6a68265345cef2d29a6903081dcf
https://github.com/systemd/systemd/commit/61556694affa290c0a16d48717b3892b85622d96
https://github.com/systemd/systemd/commit/0023dba63ed5097021cda6acb97087b687220867
https://github.com/systemd/systemd/commit/ca4736ca8d778582b0025f556a9b2078a2c0aba3
https://github.com/systemd/systemd/commit/45ca3f2d7c3b0cb248fbba3d4e4cdfac6fe4407e

[1] not officially published yet. Article on https://blog.qualys.com/vulnerabilities-threat-research/2025/05/29/qualys-tru-discovers-two-local-information-disclosure-vulnerabilities-in-apport-and-systemd-coredump-cve-2025-5054-and-cve-2025-4598

(cherry picked from commit a68c049d03b830083fba28feac95d02c1e139f47)
---
 pkgs/os-specific/linux/systemd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 825ffa4523a9..4a8a6610fe9f 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -197,7 +197,7 @@ assert withBootloader -> withEfi;
 let
   wantCurl = withRemote || withImportd;
 
-  version = "257.5";
+  version = "257.6";
 
   # Use the command below to update `releaseTimestamp` on every (major) version
   # change. More details in the commentary at mesonFlags.
@@ -215,7 +215,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "systemd";
     repo = "systemd";
     rev = "v${version}";
-    hash = "sha256-mn/JB/nrOz2TOobu2d+XBH2dVH3vn/HPvWN4Zz6s+SM=";
+    hash = "sha256-Myb/ra7NQTDzN7B9jn8svbhTrLSfiqWaSxREe/nDyYo=";
   };
 
   # On major changes, or when otherwise required, you *must* :
