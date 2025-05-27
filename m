From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/55] llm: add enable-llm-anthropic override
Date: Tue, 27 May 2025 16:27:00 +0000
Message-ID: <411459.patch.98756a6482a8@nixpkgs.nixlore.dev>
In-Reply-To: <411459@nixpkgs.nixlore.dev>
References: <411459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411459/commits/98756a6482a81e624f9815a547cbc9309170adae
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llm/package.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ll/llm/package.nix b/pkgs/by-name/ll/llm/package.nix
index 0898381b470b..e6f75b05e21d 100644
--- a/pkgs/by-name/ll/llm/package.nix
+++ b/pkgs/by-name/ll/llm/package.nix
@@ -1,3 +1,17 @@
-{ python3Packages }:
+{
+  lib,
+  python3Packages,
+  enable-llm-anthropic ? false,
+}:
 
-python3Packages.toPythonApplication python3Packages.llm
+let
+  inherit (python3Packages) toPythonApplication llm llm-anthropic;
+in
+
+toPythonApplication (
+  llm.overrideAttrs (finalAttrs: {
+    propagatedBuildInputs =
+      (finalAttrs.propagatedBuildInputs or [])
+      ++ lib.optionals enable-llm-anthropic [ llm-anthropic ];
+  })
+)
