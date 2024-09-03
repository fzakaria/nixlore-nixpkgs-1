From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fittrackee: use psycopg2-binary
Date: Tue, 03 Sep 2024 17:27:06 +0000
Message-ID: <339297.patch.d22c1f8639db@nixpkgs.nixlore.dev>
In-Reply-To: <339297@nixpkgs.nixlore.dev>
References: <339297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339297/commits/d22c1f8639db18bd99214e822f50e706dd493793
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fittrackee/package.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/fi/fittrackee/package.nix b/pkgs/by-name/fi/fittrackee/package.nix
index 23a2268c78d6..f21da61f969f 100644
--- a/pkgs/by-name/fi/fittrackee/package.nix
+++ b/pkgs/by-name/fi/fittrackee/package.nix
@@ -37,11 +37,6 @@ python.pkgs.buildPythonApplication rec {
     hash = "sha256-lTDS+HfYG6ayXDotu7M2LUrw+1ZhQ0ftw0rTn4Mr3rQ=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail psycopg2-binary psycopg2
-  '';
-
   build-system = [
     python.pkgs.poetry-core
   ];
@@ -70,7 +65,7 @@ python.pkgs.buildPythonApplication rec {
       gpxpy
       gunicorn
       humanize
-      psycopg2
+      psycopg2-binary
       pyjwt
       pyopenssl
       pytz
