From: "Mikael Fangel" <34864484+MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] changedetection-io: 0.46.04 -> 0.47.06
Date: Sun, 03 Nov 2024 23:22:31 +0000
Message-ID: <353534.patch.1bc2a95e43fa@nixpkgs.nixlore.dev>
In-Reply-To: <353534@nixpkgs.nixlore.dev>
References: <353534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353534/commits/1bc2a95e43facf3ccb1e4735c6dd51e2f6aeb081
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update
---
 pkgs/by-name/ch/changedetection-io/package.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ch/changedetection-io/package.nix b/pkgs/by-name/ch/changedetection-io/package.nix
index b87d71867d41..b5a13a11a1ec 100644
--- a/pkgs/by-name/ch/changedetection-io/package.nix
+++ b/pkgs/by-name/ch/changedetection-io/package.nix
@@ -5,26 +5,17 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "changedetection-io";
-  version = "0.46.04";
+  version = "0.47.06";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "dgtlmoon";
     repo = "changedetection.io";
     rev = "refs/tags/${version}";
-    hash = "sha256-V1nGVURA4nksDX0kXxfPbO/rB0nmECqpfysenpzcfZs=";
+    hash = "sha256-kRoHCnXYWG09lrIiBA14OzhtbTqghXck5JXXNAMMtyc=";
   };
 
-  postPatch = ''
-    substituteInPlace requirements.txt \
-      --replace "apprise~=1.8.0" "apprise" \
-      --replace "cryptography~=3.4" "cryptography" \
-      --replace "dnspython==2.6.1" "dnspython" \
-      --replace "pytest ~=7.2" "" \
-      --replace "pytest-flask ~=1.2" "" \
-      --replace "selenium~=4.14.0" "selenium" \
-      --replace "werkzeug~=3.0" "werkzeug"
-  '';
+  pythonRelaxDeps = true;
 
   propagatedBuildInputs = with python3.pkgs; [
     apprise
