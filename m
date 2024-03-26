From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/25] Avoid top-level `with ...;` in pkgs/tools/misc/pipreqs/default.nix
Date: Tue, 26 Mar 2024 19:01:19 +0000
Message-ID: <299278.patch.01c2acdc8d76@nixpkgs.nixlore.dev>
In-Reply-To: <299278@nixpkgs.nixlore.dev>
References: <299278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299278/commits/01c2acdc8d76c331b1312d1669f6161dc32949de
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/pipreqs/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/pipreqs/default.nix b/pkgs/tools/misc/pipreqs/default.nix
index 49062b3a5cb8..7785c57fcf58 100644
--- a/pkgs/tools/misc/pipreqs/default.nix
+++ b/pkgs/tools/misc/pipreqs/default.nix
@@ -1,6 +1,8 @@
 { lib, python3, fetchPypi }:
 
-with python3.pkgs;
+let
+  inherit (python3.pkgs) buildPythonApplication docopt yarg;
+in
 
 buildPythonApplication rec {
   pname = "pipreqs";
