From: "nikolaizombie1" <fabio.matos999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waypaper: 2.3 -> 2.4
Date: Sat, 21 Dec 2024 23:29:30 +0000
Message-ID: <367237.patch.6a6e990e7d18@nixpkgs.nixlore.dev>
In-Reply-To: <367237@nixpkgs.nixlore.dev>
References: <367237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367237/commits/6a6e990e7d184035f6fa6678426419f6c4fdae91
X-GitHub-Login: nikolaizombie1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waypaper/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/waypaper/package.nix b/pkgs/by-name/wa/waypaper/package.nix
index cae8f1f7c5b5..362312faa90d 100644
--- a/pkgs/by-name/wa/waypaper/package.nix
+++ b/pkgs/by-name/wa/waypaper/package.nix
@@ -9,14 +9,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "waypaper";
-  version = "2.3";
+  version = "2.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anufrievroman";
     repo = "waypaper";
-    rev = "refs/tags/${version}";
-    hash = "sha256-ty3KiKkIyv6aqTua3YUB2smYJv7dXGPP5k3lXoxDzI0=";
+    tag = "${version}";
+    hash = "sha256-bNh8WWSLgCV8PLFvDn/+AEcNOazxMEKEYv7n+L9ABTA=";
   };
 
   nativeBuildInputs = [
@@ -31,6 +31,9 @@ python3.pkgs.buildPythonApplication rec {
     python3.pkgs.platformdirs
     python3.pkgs.importlib-metadata
     python3.pkgs.pillow
+    python3.pkgs.imageio
+    python3.pkgs.imageio-ffmpeg
+    python3.pkgs.screeninfo
   ];
 
   propagatedBuildInputs = [ killall ];
