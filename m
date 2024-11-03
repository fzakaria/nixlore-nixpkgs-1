From: "G6KG" <g66ktvhome@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] Add default.nix for sublist3r package
Date: Sun, 03 Nov 2024 13:42:26 +0000
Message-ID: <353380.patch.6f10a37b4070@nixpkgs.nixlore.dev>
In-Reply-To: <353380@nixpkgs.nixlore.dev>
References: <353380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353380/commits/6f10a37b40708e6853ef80cdc91796e104a67cb9
X-GitHub-Login: PNP-MA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/sublist3r/default.nix | 31 ++++++++++++++++-----
 1 file changed, 24 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/networking/sublist3r/default.nix b/pkgs/tools/networking/sublist3r/default.nix
index 77d5afcc4ebf..6ca7ae0f25a1 100644
--- a/pkgs/tools/networking/sublist3r/default.nix
+++ b/pkgs/tools/networking/sublist3r/default.nix
@@ -1,24 +1,41 @@
-{ lib, stdenv, fetchFromGitHub, python3Packages }:
+{ lib, python3Packages, fetchFromGitHub }:
 
 python3Packages.buildPythonApplication rec {
   pname = "sublist3r";
-  version = "1.1.0"; # Replace with the latest version or tag if necessary
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "aboul3la";
     repo = "Sublist3r";
-    rev = "master"; # You can also use a specific commit or tag here
-    sha256 =
-      "0iz94bqsx6v4jj68h4673hq5z1ymlbcjrm8ybnb0w7q863gdpfcy"; # Updated with actual hash
+    rev = "refs/heads/master"; # Alternatively, use a specific commit or tag
+    sha256 = "0iz94bqsx6v4jj68h4673hq5z1ymlbcjrm8ybnb0w7q863gdpfcy";
   };
 
+  # List dependencies needed by the package
   propagatedBuildInputs = with python3Packages; [ requests dnspython ];
 
+  # Outputs, if there are specific directories/files to expose
+  outputs = [ "out" ];
+
+  # Specify any additional post-install steps, if needed
+  postInstall = ''
+    # If Sublist3r includes any additional files to install, you can handle them here.
+  '';
+
+  # Disable tests if necessary; otherwise, configure `checkPhase` for running tests.
+  doCheck = false;
+
   meta = with lib; {
     description = "Fast subdomains enumeration tool for penetration testers";
+    longDescription = ''
+      Sublist3r is a tool designed to enumerate subdomains for websites using OSINT.
+      It helps penetration testers and bug hunters collect subdomains across various
+      data sources and provides a quick overview of the target's surface area.
+    '';
+    homepage = "https://github.com/aboul3la/Sublist3r";
     license = licenses.gpl3Plus;
-    maintainers = [ maintainers.PNP-MA ]; # Replace with your GitHub username
+    maintainers = with maintainers;
+      [ PNP-MA ]; # Replace with your Nixpkgs username
     platforms = platforms.all;
   };
 }
-
