From: "G6KG" <g66ktvhome@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] Fix EditorConfig formatting for sublist3r
Date: Sun, 03 Nov 2024 13:42:28 +0000
Message-ID: <353380.patch.15e668d4cfd2@nixpkgs.nixlore.dev>
In-Reply-To: <353380@nixpkgs.nixlore.dev>
References: <353380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353380/commits/15e668d4cfd25fd3708f33526d572e183cdd619f
X-GitHub-Login: PNP-MA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sublist3r/package.nix       |  1 +
 pkgs/tools/networking/sublist3r/default.nix | 41 ---------------------
 2 files changed, 1 insertion(+), 41 deletions(-)
 delete mode 100644 pkgs/tools/networking/sublist3r/default.nix

diff --git a/pkgs/by-name/su/sublist3r/package.nix b/pkgs/by-name/su/sublist3r/package.nix
index 6ca7ae0f25a1..2b664da3ba89 100644
--- a/pkgs/by-name/su/sublist3r/package.nix
+++ b/pkgs/by-name/su/sublist3r/package.nix
@@ -39,3 +39,4 @@ python3Packages.buildPythonApplication rec {
     platforms = platforms.all;
   };
 }
+
diff --git a/pkgs/tools/networking/sublist3r/default.nix b/pkgs/tools/networking/sublist3r/default.nix
deleted file mode 100644
index 6ca7ae0f25a1..000000000000
--- a/pkgs/tools/networking/sublist3r/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ lib, python3Packages, fetchFromGitHub }:
-
-python3Packages.buildPythonApplication rec {
-  pname = "sublist3r";
-  version = "1.1.0";
-
-  src = fetchFromGitHub {
-    owner = "aboul3la";
-    repo = "Sublist3r";
-    rev = "refs/heads/master"; # Alternatively, use a specific commit or tag
-    sha256 = "0iz94bqsx6v4jj68h4673hq5z1ymlbcjrm8ybnb0w7q863gdpfcy";
-  };
-
-  # List dependencies needed by the package
-  propagatedBuildInputs = with python3Packages; [ requests dnspython ];
-
-  # Outputs, if there are specific directories/files to expose
-  outputs = [ "out" ];
-
-  # Specify any additional post-install steps, if needed
-  postInstall = ''
-    # If Sublist3r includes any additional files to install, you can handle them here.
-  '';
-
-  # Disable tests if necessary; otherwise, configure `checkPhase` for running tests.
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Fast subdomains enumeration tool for penetration testers";
-    longDescription = ''
-      Sublist3r is a tool designed to enumerate subdomains for websites using OSINT.
-      It helps penetration testers and bug hunters collect subdomains across various
-      data sources and provides a quick overview of the target's surface area.
-    '';
-    homepage = "https://github.com/aboul3la/Sublist3r";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers;
-      [ PNP-MA ]; # Replace with your Nixpkgs username
-    platforms = platforms.all;
-  };
-}
