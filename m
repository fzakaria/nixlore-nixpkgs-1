From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] formats.envvars: add tests
Date: Sat, 10 Feb 2024 02:10:30 +0000
Message-ID: <287633.patch.bca4b42d0828@nixpkgs.nixlore.dev>
In-Reply-To: <287633@nixpkgs.nixlore.dev>
References: <287633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287633/commits/bca4b42d082836b19970398092d540e40e3ccc9e
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/tests/formats.nix | 52 +++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
index b7e100dd73bc..cfd210bd1138 100644
--- a/pkgs/pkgs-lib/tests/formats.nix
+++ b/pkgs/pkgs-lib/tests/formats.nix
@@ -250,4 +250,56 @@ in runBuildTests {
       \u0627\u0644\u062c\u0628\u0631 = \u0623\u0643\u062b\u0631 \u0645\u0646 \u0645\u062c\u0631\u062f \u0623\u0631\u0642\u0627\u0645
     '';
   };
+
+  testEnvvars = {
+    drv = evalFormat formats.envvars {} {
+      A = 1;
+      B = "two";
+      C = 3.14;
+      D = [ "a" "b" "c" ];
+      E = null;
+      F = true;
+      G = false;
+      H = (formats.envvars {}).lib.mkUnescaped "$(\"ls\")";
+      I = [ "a" 2 ((formats.envvars {}).lib.mkUnescaped "$(\"ls\")") ];
+    };
+    expected = ''
+      A='1'
+      B='two'
+      C='3.140000'
+      D='a,b,c'
+      F='true'
+      G='false'
+      H="$("ls")"
+      I="a,2,$("ls")"
+    '';
+  };
+
+  testEnvvarsAlternative = {
+    drv = evalFormat formats.envvars {
+      export = true;
+      listToStringSep = ":";
+      boolToStringFn = b: if b then "1" else "0";
+    } {
+      A = 1;
+      B = "two";
+      C = 3.14;
+      D = [ "a" "b" "c" ];
+      E = null;
+      F = true;
+      G = false;
+      H = (formats.envvars {}).lib.mkUnescaped "$(\"ls\")";
+      I = [ "a" 2 ((formats.envvars {}).lib.mkUnescaped "$(\"ls\")") ];
+    };
+    expected = ''
+      export A='1'
+      export B='two'
+      export C='3.140000'
+      export D='a:b:c'
+      export F='1'
+      export G='0'
+      export H="$("ls")"
+      export I="a:2:$("ls")"
+    '';
+  };
 }
