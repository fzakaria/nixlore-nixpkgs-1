From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/25] Avoid top-level `with ...;` in pkgs/tools/security/ssh-mitm/default.nix
Date: Tue, 26 Mar 2024 19:01:08 +0000
Message-ID: <299278.patch.dfa1015b9e53@nixpkgs.nixlore.dev>
In-Reply-To: <299278@nixpkgs.nixlore.dev>
References: <299278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299278/commits/dfa1015b9e535a94b89b91f6ecf5b8ac59daa40d
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ssh-mitm/default.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/ssh-mitm/default.nix b/pkgs/tools/security/ssh-mitm/default.nix
index 9d40f86354b5..eb4f60966bd0 100644
--- a/pkgs/tools/security/ssh-mitm/default.nix
+++ b/pkgs/tools/security/ssh-mitm/default.nix
@@ -17,8 +17,21 @@ let
       });
     };
   };
+
+  inherit (py.pkgs)
+    argcomplete
+    buildPythonApplication
+    colored
+    icecream
+    packaging
+    paramiko
+    pytz
+    pyyaml
+    rich
+    setuptools
+    sshpubkeys
+    ;
 in
-with py.pkgs;
 
 buildPythonApplication rec {
   pname = "ssh-mitm";
