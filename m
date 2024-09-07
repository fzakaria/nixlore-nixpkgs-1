From: "Roland Coeurjoly" <rolandcoeurjoly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] remove overuse of with lib;
Date: Sat, 07 Sep 2024 16:54:10 +0000
Message-ID: <340339.patch.b055b8c46745@nixpkgs.nixlore.dev>
In-Reply-To: <340339@nixpkgs.nixlore.dev>
References: <340339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340339/commits/b055b8c467450b972332d18d02fe901909e115da
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Radik Islamov <vizid1337@gmail.com>
---
 pkgs/development/python-modules/pytest-alembic/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-alembic/default.nix b/pkgs/development/python-modules/pytest-alembic/default.nix
index 7f0398690629..632240c8f2af 100644
--- a/pkgs/development/python-modules/pytest-alembic/default.nix
+++ b/pkgs/development/python-modules/pytest-alembic/default.nix
@@ -26,10 +26,10 @@ buildPythonPackage rec {
     sqlalchemy
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Pytest plugin to test alembic migrations (with default tests) and which enables you to write tests specific to your migrations.";
     homepage = "https://github.com/schireson/pytest-alembic";
-    license = licenses.mit;
-    maintainers = with maintainers; [ rcoeurjoly ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ rcoeurjoly ];
   };
 }
