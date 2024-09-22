From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3{11,12}Packages.gcs-oauth2-boto-plugin: drop
Date: Sun, 22 Sep 2024 13:59:21 +0000
Message-ID: <343727.patch.76e8642c9483@nixpkgs.nixlore.dev>
In-Reply-To: <343727@nixpkgs.nixlore.dev>
References: <343727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343727/commits/76e8642c948313de4080b27aee8c404fac2771cd
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a plugin for boto, which has been deprecated for years,
and is broken and due for removal.
---
 .../gcs-oauth2-boto-plugin/default.nix        | 61 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 63 deletions(-)
 delete mode 100644 pkgs/development/python-modules/gcs-oauth2-boto-plugin/default.nix

diff --git a/pkgs/development/python-modules/gcs-oauth2-boto-plugin/default.nix b/pkgs/development/python-modules/gcs-oauth2-boto-plugin/default.nix
deleted file mode 100644
index 0cb900cffb8d..000000000000
--- a/pkgs/development/python-modules/gcs-oauth2-boto-plugin/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  boto,
-  buildPythonPackage,
-  fetchFromGitHub,
-  freezegun,
-  google-reauth,
-  httplib2,
-  oauth2client,
-  pyopenssl,
-  pytestCheckHook,
-  pythonOlder,
-  retry-decorator,
-  rsa,
-  six,
-}:
-
-buildPythonPackage rec {
-  pname = "gcs-oauth2-boto-plugin";
-  version = "3.0";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchFromGitHub {
-    owner = "GoogleCloudPlatform";
-    repo = pname;
-    rev = "refs/tags/v${version}";
-    hash = "sha256-slTxh2j9VhLiSyiTmJIFFakzpzH/+mgilDRxx0VqqKQ=";
-  };
-
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "rsa==4.7.2" "rsa" \
-      --replace "version='2.7'" "version='${version}'"
-  '';
-
-  propagatedBuildInputs = [
-    boto
-    freezegun
-    google-reauth
-    httplib2
-    oauth2client
-    pyopenssl
-    retry-decorator
-    rsa
-    six
-  ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  pythonImportsCheck = [ "gcs_oauth2_boto_plugin" ];
-
-  meta = with lib; {
-    description = "Auth plugin allowing use the use of OAuth 2.0 credentials for Google Cloud Storage";
-    homepage = "https://github.com/GoogleCloudPlatform/gcs-oauth2-boto-plugin";
-    changelog = "https://github.com/GoogleCloudPlatform/gcs-oauth2-boto-plugin/releases/tag/v${version}";
-    license = with licenses; [ asl20 ];
-    maintainers = with maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 3bcb357458f8..42d79895a743 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -219,6 +219,7 @@ mapAliases ({
   fritzprofiles = throw "fritzprofiles was removed from nixpkgs, because it was removed as dependency of home-assistant for which it was pacakged."; # added 2024-01-05
   garages-amsterdam = throw "garages-amsterdam has been renamed odp-amsterdam."; # added 2023-01-04
   garminconnect-ha = garminconnect; # added 2022-02-05
+  gcs-oauth2-boto-plugin = throw "gcs-oauth2-boto-plugin was removed as it depends on the removed boto package"; # Added 2024-09-22
   gdtoolkit = throw "gdtoolkit has been promoted to a top-level attribute name: `pkgs.gdtoolkit`"; # added 2023-02-15
   GeoIP = geoip; # added 2023-02-19
   gigalixir = throw "gigalixir has been promoted to a top-level attribute name: `pkgs.gigalixir`"; # Added 2022-10-02
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a9231aecd6e8..98a9aaef74c9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4873,8 +4873,6 @@ self: super: with self; {
 
   gcovr = callPackage ../development/python-modules/gcovr { };
 
-  gcs-oauth2-boto-plugin = callPackage ../development/python-modules/gcs-oauth2-boto-plugin { };
-
   gcsa = callPackage ../development/python-modules/gcsa { };
 
   gcsfs = callPackage ../development/python-modules/gcsfs { };
