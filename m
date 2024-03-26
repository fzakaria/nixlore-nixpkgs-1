From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/25] Avoid top-level `with ...;` in pkgs/tools/admin/oci-cli/default.nix
Date: Tue, 26 Mar 2024 19:01:28 +0000
Message-ID: <299278.patch.ad1a5841da07@nixpkgs.nixlore.dev>
In-Reply-To: <299278@nixpkgs.nixlore.dev>
References: <299278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299278/commits/ad1a5841da075df3130870bf9b9931689744b792
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/oci-cli/default.nix | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/oci-cli/default.nix b/pkgs/tools/admin/oci-cli/default.nix
index a84c62ca6330..66b2bd00adb0 100644
--- a/pkgs/tools/admin/oci-cli/default.nix
+++ b/pkgs/tools/admin/oci-cli/default.nix
@@ -32,8 +32,26 @@ let
 
     };
   };
+
+  inherit (py.pkgs)
+    arrow
+    buildPythonApplication
+    certifi
+    click
+    cryptography
+    jmespath
+    oci
+    prompt-toolkit
+    pyopenssl
+    python-dateutil
+    pytz
+    pyyaml
+    retrying
+    setuptools
+    six
+    terminaltables
+    ;
 in
-with py.pkgs;
 
 buildPythonApplication rec {
   pname = "oci-cli";
