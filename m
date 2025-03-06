From: =?utf-8?q?Cezary_Dro=C5=BCak?= <cezary@drozak.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kas: pass TERMINFO environment variable
Date: Thu, 06 Mar 2025 13:55:36 +0000
Message-ID: <387602.patch.c552738113ec@nixpkgs.nixlore.dev>
In-Reply-To: <387602@nixpkgs.nixlore.dev>
References: <387602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387602/commits/c552738113ecaecd0f6021f01bf753fb2f3f8fc8
X-GitHub-Login: cezdro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kas/package.nix             |  2 ++
 pkgs/by-name/ka/kas/pass-terminfo-env.patch | 13 +++++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/by-name/ka/kas/pass-terminfo-env.patch

diff --git a/pkgs/by-name/ka/kas/package.nix b/pkgs/by-name/ka/kas/package.nix
index e5d9217e636f..07f99199c362 100644
--- a/pkgs/by-name/ka/kas/package.nix
+++ b/pkgs/by-name/ka/kas/package.nix
@@ -17,6 +17,8 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-P2I3lLa8kuCORdlrwcswrWFwOA8lW2WL4Apv/2T7+f8=";
   };
 
+  patches = [ ./pass-terminfo-env.patch ];
+
   propagatedBuildInputs = with python3.pkgs; [
     setuptools
     kconfiglib
diff --git a/pkgs/by-name/ka/kas/pass-terminfo-env.patch b/pkgs/by-name/ka/kas/pass-terminfo-env.patch
new file mode 100644
index 000000000000..346cf3a7f964
--- /dev/null
+++ b/pkgs/by-name/ka/kas/pass-terminfo-env.patch
@@ -0,0 +1,13 @@
+diff --git a/kas/libkas.py b/kas/libkas.py
+index d9db5c6..42ae1ca 100644
+--- a/kas/libkas.py
++++ b/kas/libkas.py
+@@ -322,7 +322,7 @@ def get_build_environ(build_system):
+         env.update({'BB_ENV_EXTRAWHITE': extra_white})
+ 
+     env_vars.extend(['SSH_AUTH_SOCK',
+-                     'SHELL', 'TERM',
++                     'SHELL', 'TERM', 'TERMINFO',
+                      'GIT_PROXY_COMMAND', 'NO_PROXY'])
+ 
+     for env_var in env_vars:
