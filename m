From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] OVMF: fix eval/build on i686
Date: Thu, 06 Jun 2024 18:43:52 +0000
Message-ID: <317807.patch.d1cfd3dd1d7f@nixpkgs.nixlore.dev>
In-Reply-To: <317807@nixpkgs.nixlore.dev>
References: <317807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317807/commits/d1cfd3dd1d7f6cb3e9f05d0b6695f0096d40a6a8
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3933d4a0da6036bdb9b92669aa779fe4da1adb42)
---
 pkgs/applications/virtualization/OVMF/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
index 79df60253ff5..60eaa6428d62 100644
--- a/pkgs/applications/virtualization/OVMF/default.nix
+++ b/pkgs/applications/virtualization/OVMF/default.nix
@@ -44,6 +44,10 @@
 let
 
   platformSpecific = {
+    i686.msVarsArgs = {
+      flavor = "OVMF";
+      archDir = "Ia32";
+    };
     x86_64.msVarsArgs = {
       flavor = "OVMF_4M";
       archDir = "X64";
