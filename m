From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/25] Avoid top-level `with ...;` in pkgs/tools/networking/nyx/default.nix
Date: Tue, 26 Mar 2024 19:01:13 +0000
Message-ID: <299278.patch.0d6a87d189a2@nixpkgs.nixlore.dev>
In-Reply-To: <299278@nixpkgs.nixlore.dev>
References: <299278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299278/commits/0d6a87d189a261aba88448adbd9e266830f1aa9e
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/nyx/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/nyx/default.nix b/pkgs/tools/networking/nyx/default.nix
index cb697e0f5e66..7cbdc6ea9892 100644
--- a/pkgs/tools/networking/nyx/default.nix
+++ b/pkgs/tools/networking/nyx/default.nix
@@ -1,6 +1,8 @@
 { lib, python3Packages, fetchPypi }:
 
-with python3Packages;
+let
+  inherit (python3Packages) buildPythonApplication stem;
+in
 
 buildPythonApplication rec {
   pname = "nyx";
