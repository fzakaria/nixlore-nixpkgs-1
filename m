From: "Mikael Fangel" <34864484+MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] changedetection-io: 0.46.04 -> 0.47.06
Date: Tue, 12 Nov 2024 12:46:49 +0000
Message-ID: <355413.patch.bcb1f91f3e51@nixpkgs.nixlore.dev>
In-Reply-To: <355413@nixpkgs.nixlore.dev>
References: <355413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355413/commits/bcb1f91f3e51cf6764250d6816a372b00160fb6f
X-GitHub-Login: genga898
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
