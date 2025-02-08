From: "lassulus" <git@lassul.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pulsectl-asyncio: fix build
Date: Sat, 08 Feb 2025 03:28:37 +0000
Message-ID: <380272.patch.44114d2703e0@nixpkgs.nixlore.dev>
In-Reply-To: <380272@nixpkgs.nixlore.dev>
References: <380272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380272/commits/44114d2703e050d4488068db68d79c3705ddf062
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pulsectl-asyncio/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pulsectl-asyncio/default.nix b/pkgs/development/python-modules/pulsectl-asyncio/default.nix
index b89dad1023a2..59974681cf1b 100644
--- a/pkgs/development/python-modules/pulsectl-asyncio/default.nix
+++ b/pkgs/development/python-modules/pulsectl-asyncio/default.nix
@@ -21,6 +21,10 @@ buildPythonPackage rec {
     hash = "sha256-lHVLrkFdNM8Y4t6TcXYnX8sQ4COrW3vV2sTDWeI4xZU=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.cfg --replace-fail "pulsectl >=23.5.0,<=24.11.0" "pulsectl >=23.5.0"
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [ pulsectl ];
