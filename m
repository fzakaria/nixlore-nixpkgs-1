From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tracee: add passthru.updateScript
Date: Mon, 04 Nov 2024 01:17:42 +0000
Message-ID: <353550.patch.a3d9b3830139@nixpkgs.nixlore.dev>
In-Reply-To: <353550@nixpkgs.nixlore.dev>
References: <353550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353550/commits/a3d9b38301392fec2aea7db9871d3a8d8f74093f
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tracee/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tracee/package.nix b/pkgs/by-name/tr/tracee/package.nix
index fb0504f56ee3..f2e2906575c5 100644
--- a/pkgs/by-name/tr/tracee/package.nix
+++ b/pkgs/by-name/tr/tracee/package.nix
@@ -14,6 +14,7 @@
   testers,
   tracee,
   makeWrapper,
+  nix-update-script,
 }:
 
 buildGoModule rec {
@@ -98,7 +99,9 @@ buildGoModule rec {
     };
   };
 
-  meta = with lib; {
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
     homepage = "https://aquasecurity.github.io/tracee/latest/";
     changelog = "https://github.com/aquasecurity/tracee/releases/tag/v${version}";
     description = "Linux Runtime Security and Forensics using eBPF";
@@ -110,13 +113,13 @@ buildGoModule rec {
       is delivered as a Docker image that monitors the OS and detects suspicious
       behavior based on a pre-defined set of behavioral patterns.
     '';
-    license = with licenses; [
+    license = with lib.licenses; [
       # general license
       asl20
       # pkg/ebpf/c/*
       gpl2Plus
     ];
-    maintainers = with maintainers; [ jk ];
+    maintainers = with lib.maintainers; [ jk ];
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
