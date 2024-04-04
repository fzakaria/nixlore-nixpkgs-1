From: "FlyingWombat" <25214020+FlyingWombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xonsh: pin prompt-toolkit version
Date: Thu, 04 Apr 2024 23:20:40 +0000
Message-ID: <301670.patch.966f45c111e7@nixpkgs.nixlore.dev>
In-Reply-To: <301670@nixpkgs.nixlore.dev>
References: <301670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301670/commits/966f45c111e7778b70c16896207cae37e5b0698b
X-GitHub-Login: FlyingWombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bug upstream introduced in version 3.0.41 causes xonsh to randomly crash.
See https://github.com/xonsh/xonsh/issues/5241
---
 pkgs/by-name/xo/xonsh/unwrapped.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xo/xonsh/unwrapped.nix b/pkgs/by-name/xo/xonsh/unwrapped.nix
index b0115dc247c4..5dddad461ba3 100644
--- a/pkgs/by-name/xo/xonsh/unwrapped.nix
+++ b/pkgs/by-name/xo/xonsh/unwrapped.nix
@@ -5,11 +5,21 @@
 , gitUpdater
 , glibcLocales
 , python3
+, fetchPypi
 }:
 
 let
   pname = "xonsh";
   version = "0.15.1";
+  # workaround for https://github.com/xonsh/xonsh/issues/5241
+  prompt-toolkit-pinned = python3.pkgs.prompt-toolkit.overridePythonAttrs(old: rec{
+    version = "3.0.40";
+    src = fetchPypi {
+      pname = "prompt_toolkit";
+      inherit version;
+      hash = "sha256-o3HAa7HWbNSZ/s1wjlDAtq4ArLqYIrozxYbi8W0bc54=";
+    };
+  });
 in
 python3.pkgs.buildPythonApplication {
   inherit pname version;
@@ -31,7 +41,7 @@ python3.pkgs.buildPythonApplication {
 
   propagatedBuildInputs = with python3.pkgs; [
     ply
-    prompt-toolkit
+    prompt-toolkit-pinned
     pygments
   ];
 
