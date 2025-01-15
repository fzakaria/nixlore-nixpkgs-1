From: "Jasper Chan" <jasperchan515@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.django-q2: fix hiredis override (fixes #373982)
Date: Wed, 15 Jan 2025 08:46:46 +0000
Message-ID: <373988.patch.5da8a1aebd15@nixpkgs.nixlore.dev>
In-Reply-To: <373988@nixpkgs.nixlore.dev>
References: <373988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373988/commits/5da8a1aebd158464e4349832e78c869781f7fba9
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-q2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-q2/default.nix b/pkgs/development/python-modules/django-q2/default.nix
index c9ec30eba2e5..3f83d115764f 100644
--- a/pkgs/development/python-modules/django-q2/default.nix
+++ b/pkgs/development/python-modules/django-q2/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "django-q2";
     repo = "django-q2";
-    rev = "refs/tags/v${version}";
+    tag = "v${version}";
     hash = "sha256-mp/IZkfT64xW42B1TEO6lSHxvLQbeH4td8vqZH7wUxM=";
   };
 
@@ -53,7 +53,7 @@ buildPythonPackage rec {
       new: old: {
         version = "3.1.0";
         src = old.src.override {
-          rev = "refs/tags/v${new.version}";
+          tag = "v${new.version}";
           hash = "sha256-ID5OJdARd2N2GYEpcYOpxenpZlhWnWr5fAClAgqEgGg=";
         };
       }
