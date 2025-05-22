From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pkgs/stdenv/darwin: inherit cc to prevent infinite recursion
Date: Thu, 22 May 2025 18:40:02 +0000
Message-ID: <409851.patch.d33a89db9a32@nixpkgs.nixlore.dev>
In-Reply-To: <409851@nixpkgs.nixlore.dev>
References: <409851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409851/commits/d33a89db9a32f3a1984c1ebea1b36f1585d18761
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/darwin/default.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index d7f4145ed3b9..dba776d69418 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -594,6 +594,9 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
       overrides = self: super: {
         inherit (prevStage) ccWrapperStdenv cctools ld64;
 
+        # TODO: change this when CC is no longer provided by the stdenv
+        inherit (self.stdenv) cc;
+
         binutils-unwrapped = builtins.throw "nothing in the Darwin bootstrap should depend on GNU binutils";
         curl = builtins.throw "nothing in the Darwin bootstrap can depend on curl";
 
@@ -735,6 +738,9 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
           {
             inherit (prevStage) ccWrapperStdenv;
 
+            # TODO: change this when CC is no longer provided by the stdenv
+            inherit (self.stdenv) cc;
+
             # Disable ld64’s install check phase because the required LTO libraries are not built yet.
             ld64 = super.ld64.overrideAttrs { doInstallCheck = false; };
 
@@ -800,6 +806,9 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
           {
             inherit (prevStage) ccWrapperStdenv;
 
+            # TODO: change this when CC is no longer provided by the stdenv
+            inherit (self.stdenv) cc;
+
             # Avoid an infinite recursion due to the SDK’s including ncurses, which depends on bash in its `dev` output.
             bashNonInteractive = super.bashNonInteractive.override { stdenv = self.darwin.bootstrapStdenv; };
 
@@ -884,6 +893,9 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
           {
             inherit (prevStage) ccWrapperStdenv;
 
+            # TODO: change this when CC is no longer provided by the stdenv
+            inherit (self.stdenv) cc;
+
             # Disable tests because they use dejagnu, which fails to run.
             libffi = super.libffi.override { doCheck = false; };
 
@@ -965,6 +977,9 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
           {
             inherit (prevStage) ccWrapperStdenv;
 
+            # TODO: change this when CC is no longer provided by the stdenv
+            inherit (self.stdenv) cc;
+
             # Rebuild locales and sigtool with the new clang.
             darwin = super.darwin.overrideScope (
               _: superDarwin:
@@ -1204,6 +1219,8 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
                 patch
                 ;
 
+              inherit cc;
+
               "apple-sdk_${sdkMajorVersion}" = self.apple-sdk;
 
               darwin = super.darwin.overrideScope (
