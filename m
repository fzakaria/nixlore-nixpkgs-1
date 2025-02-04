From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] weblate: unpin rapidfuzz
Date: Tue, 04 Feb 2025 08:56:07 +0000
Message-ID: <379298.patch.fc0bacdbb0d1@nixpkgs.nixlore.dev>
In-Reply-To: <379298@nixpkgs.nixlore.dev>
References: <379298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379298/commits/fc0bacdbb0d1fc8c3748443bc47357957b58ee91
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weblate/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index fc672746baf2..c5e954134479 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -68,6 +68,10 @@ python.pkgs.buildPythonApplication rec {
       ${python.pythonOnBuildForHost.interpreter} manage.py compress
     '';
 
+  pythonRelaxDeps = [
+    "rapidfuzz"
+  ];
+
   dependencies =
     with python.pkgs;
     [
