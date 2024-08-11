From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.django-redis: fix tests on Darwin
Date: Sun, 11 Aug 2024 15:34:37 +0000
Message-ID: <333933.patch.e707213f12fa@nixpkgs.nixlore.dev>
In-Reply-To: <333933@nixpkgs.nixlore.dev>
References: <333933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333933/commits/e707213f12faf58c872580ba4ff75c93a602aa00
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-redis/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/django-redis/default.nix b/pkgs/development/python-modules/django-redis/default.nix
index 95996d0afa6a..eefb715e1708 100644
--- a/pkgs/development/python-modules/django-redis/default.nix
+++ b/pkgs/development/python-modules/django-redis/default.nix
@@ -86,6 +86,8 @@ buildPythonPackage rec {
     "test_delete_pattern_calls_scan_iter_with_count_if_itersize_given"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = with lib; {
     description = "Full featured redis cache backend for Django";
     homepage = "https://github.com/jazzband/django-redis";
