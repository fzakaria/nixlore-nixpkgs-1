From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.accelerate: Add huggingface-hub
Date: Sat, 02 Nov 2024 17:57:46 +0000
Message-ID: <353184.patch.ab06b3bd6c52@nixpkgs.nixlore.dev>
In-Reply-To: <353184@nixpkgs.nixlore.dev>
References: <353184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353184/commits/ab06b3bd6c52ba83a0131865820f1a8e695b33be
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add huggingface-hub to the dependencies, this should fix various import
errors.

Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 pkgs/development/python-modules/accelerate/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/accelerate/default.nix b/pkgs/development/python-modules/accelerate/default.nix
index bcbd29bcc963..70c5ac7822c1 100644
--- a/pkgs/development/python-modules/accelerate/default.nix
+++ b/pkgs/development/python-modules/accelerate/default.nix
@@ -12,6 +12,7 @@
   setuptools,
 
   # dependencies
+  huggingface-hub,
   numpy,
   packaging,
   psutil,
@@ -45,6 +46,7 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
+    huggingface-hub
     numpy
     packaging
     psutil
