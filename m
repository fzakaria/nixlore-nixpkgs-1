From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.django-anymail: refactor
Date: Thu, 08 Aug 2024 02:24:56 +0000
Message-ID: <333136.patch.fa29eae245b7@nixpkgs.nixlore.dev>
In-Reply-To: <333136@nixpkgs.nixlore.dev>
References: <333136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333136/commits/fa29eae245b7ea65a411c2ebd0b0ce36a69c615e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/django-anymail/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/django-anymail/default.nix b/pkgs/development/python-modules/django-anymail/default.nix
index 4ae128109e53..ca5f881f3a3a 100644
--- a/pkgs/development/python-modules/django-anymail/default.nix
+++ b/pkgs/development/python-modules/django-anymail/default.nix
@@ -27,9 +27,9 @@ buildPythonPackage rec {
     hash = "sha256-gJrGrezaRY0htS+ouNj1sOBR7jMYvQC1oqn/smzExtc=";
   };
 
-  nativeBuildInputs = [ hatchling ];
+  build-system = [ hatchling ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     django
     requests
     urllib3
@@ -38,9 +38,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     mock
     responses
-  ] ++ passthru.optional-dependencies.amazon-ses;
+  ] ++ optional-dependencies.amazon-ses;
 
-  passthru.optional-dependencies = {
+  optional-dependencies = {
     amazon-ses = [ boto3 ];
   };
 
