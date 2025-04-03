From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] Revert "mailman: remove passlib constraint"
Date: Thu, 03 Apr 2025 21:34:44 +0000
Message-ID: <395862.patch.8924a0565162@nixpkgs.nixlore.dev>
In-Reply-To: <395862@nixpkgs.nixlore.dev>
References: <395862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395862/commits/8924a056516219d7100ac0f76bd6a79857271e0c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 0c1b9474d86bbca1fad0ce7288115b6547aaaf9e.
---
 pkgs/servers/mail/mailman/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/servers/mail/mailman/package.nix b/pkgs/servers/mail/mailman/package.nix
index 6e0df870b378..cb5dc354cf74 100644
--- a/pkgs/servers/mail/mailman/package.nix
+++ b/pkgs/servers/mail/mailman/package.nix
@@ -26,11 +26,6 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  pythonRemoveDeps = [
-    # distinfo renamed to libpass
-    "passlib"
-  ];
-
   dependencies = with python3.pkgs; [
     aiosmtpd
     alembic
