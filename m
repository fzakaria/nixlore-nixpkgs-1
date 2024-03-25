From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/20] Avoid top-level `with ...;` in pkgs/development/tools/pylint-exit/default.nix
Date: Mon, 25 Mar 2024 21:35:05 +0000
Message-ID: <299022.patch.946bc1553475@nixpkgs.nixlore.dev>
In-Reply-To: <299022@nixpkgs.nixlore.dev>
References: <299022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299022/commits/946bc1553475853b748c2a23860e5a524dbc36c4
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pylint-exit/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/pylint-exit/default.nix b/pkgs/development/tools/pylint-exit/default.nix
index 6bd5591b57e9..13960832e80a 100644
--- a/pkgs/development/tools/pylint-exit/default.nix
+++ b/pkgs/development/tools/pylint-exit/default.nix
@@ -1,6 +1,10 @@
 { lib, fetchFromGitHub, python3Packages }:
 
-with python3Packages; buildPythonApplication rec {
+let
+  inherit (python3Packages) buildPythonApplication m2r python;
+in
+
+buildPythonApplication rec {
   pname = "pylint-exit";
   version = "1.2.0";
 
