From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] todoman: 4.4.0 -> 4.5.0
Date: Fri, 11 Oct 2024 16:49:58 +0000
Message-ID: <347956.patch.d7356ad0568f@nixpkgs.nixlore.dev>
In-Reply-To: <347956@nixpkgs.nixlore.dev>
References: <347956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347956/commits/d7356ad0568f69056f11d2f7cb6dc9e20c519586
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/pimutils/todoman/blob/v4.5.0/CHANGELOG.rst#L7-L18
for the changelog. Removes pytz dependency.
---
 pkgs/by-name/to/todoman/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/to/todoman/package.nix b/pkgs/by-name/to/todoman/package.nix
index 75adb0425cc9..f79a54245f8c 100644
--- a/pkgs/by-name/to/todoman/package.nix
+++ b/pkgs/by-name/to/todoman/package.nix
@@ -8,14 +8,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "todoman";
-  version = "4.4.0";
+  version = "4.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pimutils";
     repo = "todoman";
     rev = "refs/tags/v${version}";
-    hash = "sha256-5tQaNT6QVN9mxa9t6OvMux4ZGy4flUqszTAwet2QL0w=";
+    hash = "sha256-sk5LgFNo5Dc+oHCLu464Q1g0bk1QGsA7xMtMiits/8c=";
   };
 
   nativeBuildInputs = [
@@ -34,9 +34,7 @@ python3.pkgs.buildPythonApplication rec {
     humanize
     icalendar
     parsedatetime
-    python-dateutil
     pyxdg
-    pytz
     tabulate
     urwid
   ];
@@ -44,8 +42,9 @@ python3.pkgs.buildPythonApplication rec {
   nativeCheckInputs = with python3.pkgs; [
     freezegun
     hypothesis
-    pytestCheckHook
     pytest-cov-stub
+    pytestCheckHook
+    pytz
   ];
 
   postInstall = ''
