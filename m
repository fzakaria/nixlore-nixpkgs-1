From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] buildShellEnv: Make prompt overridable
Date: Mon, 29 Jul 2024 08:32:57 +0000
Message-ID: <330822.patch.fd0b01320aa6@nixpkgs.nixlore.dev>
In-Reply-To: <330822@nixpkgs.nixlore.dev>
References: <330822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330822/commits/fd0b01320aa6fbace1376b0e67713001f438d18b
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dev-shell-tools/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/dev-shell-tools/default.nix b/pkgs/build-support/dev-shell-tools/default.nix
index 62395f6b7dda..2310af5a0fae 100644
--- a/pkgs/build-support/dev-shell-tools/default.nix
+++ b/pkgs/build-support/dev-shell-tools/default.nix
@@ -85,7 +85,11 @@ rec {
     );
 
   buildShellEnv =
-    { drvAttrs }:
+    {
+      drvAttrs,
+      promptPrefix ? "build shell",
+      promptName ? null,
+    }:
     let
       name = drvAttrs.pname or drvAttrs.name or "shell";
       env = unstructuredDerivationInputEnv { inherit drvAttrs; };
@@ -126,7 +130,9 @@ rec {
         esac
 
         # Prefix a line to the prompt to indicate that we are in a build shell
-        PS1=$"\n(\[\033[1;33m\]build shell: \[\033[1;34m\]$name\[\033[1;33m\]\[\033[0m\]) $PS1"
+        PS1=$"\n(\[\033[1;33m\]"${lib.escapeShellArg promptPrefix}$": \[\033[1;34m\]"${
+          if promptName != null then lib.escapeShellArg promptName else ''"$name"''
+        }"\[\033[1;33m\]\[\033[0m\]) $PS1"
 
         runHook shellHook
       '';
