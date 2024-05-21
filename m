From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.python-telegram-bot: refactor
Date: Tue, 21 May 2024 04:57:28 +0000
Message-ID: <313299.patch.18c46374da9d@nixpkgs.nixlore.dev>
In-Reply-To: <313299@nixpkgs.nixlore.dev>
References: <313299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313299/commits/18c46374da9d48b33173982d6682608aa62d4f6f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-telegram-bot/default.nix          | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/python-telegram-bot/default.nix b/pkgs/development/python-modules/python-telegram-bot/default.nix
index e826133e4ccc..627e36934156 100644
--- a/pkgs/development/python-modules/python-telegram-bot/default.nix
+++ b/pkgs/development/python-modules/python-telegram-bot/default.nix
@@ -15,7 +15,6 @@
 , pythonOlder
 , pytz
 , setuptools
-, wheel
 , tornado
 }:
 
@@ -33,12 +32,11 @@ buildPythonPackage rec {
     hash = "sha256-l5twJbyZh30+pt9DsCpQRuSav8qYNGlIhQW0qY9BmO4=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
-    wheel
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     aiolimiter
     apscheduler
     cachetools
