From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.django-registration: remove (incorrect) disabled attribute
Date: Sun, 02 Feb 2025 21:52:59 +0000
Message-ID: <378944.patch.5325b6bee625@nixpkgs.nixlore.dev>
In-Reply-To: <378944@nixpkgs.nixlore.dev>
References: <378944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378944/commits/5325b6bee625458963d8de12a27a28d684b92144
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-registration/default.nix        | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/django-registration/default.nix b/pkgs/development/python-modules/django-registration/default.nix
index 2e91cda32f98..b2fb52042cf8 100644
--- a/pkgs/development/python-modules/django-registration/default.nix
+++ b/pkgs/development/python-modules/django-registration/default.nix
@@ -1,13 +1,11 @@
 {
   lib,
   buildPythonPackage,
+  fetchFromGitHub,
+  pdm-backend,
   confusable-homoglyphs,
   coverage,
   django,
-  fetchFromGitHub,
-  pdm-backend,
-  pythonAtLeast,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -15,8 +13,6 @@ buildPythonPackage rec {
   version = "5.1.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.9" || pythonAtLeast "3.13";
-
   src = fetchFromGitHub {
     owner = "ubernostrum";
     repo = "django-registration";
