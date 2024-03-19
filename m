From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/67] Avoid top-level `with ...;` in pkgs/development/tools/pylint-exit/default.nix
Date: Tue, 19 Mar 2024 23:08:12 +0000
Message-ID: <297289.patch.3a490b584ca5@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289/commits/3a490b584ca5763153929db1dcb82be6c3f8f36c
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
 
