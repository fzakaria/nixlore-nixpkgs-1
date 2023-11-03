From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenvAdapters.overrideSDK: propagate SDK to bintools
Date: Fri, 03 Nov 2023 03:44:30 +0000
Message-ID: <265139.patch.e2a82d4c483f@nixpkgs.nixlore.dev>
In-Reply-To: <265139@nixpkgs.nixlore.dev>
References: <265139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265139/commits/e2a82d4c483f308eb36d5c8600c8b31f77f43491
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The deployment target and SDK version is set in the bintools-wrapper.
While not having the correct SDK is mostly harmless, failing to
propagate it results in x86_64-darwin applications built with the 11.0
SDK that fail to support dark mode on macOS releases supporting it.
---
 pkgs/stdenv/adapters.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 977ef2eef9c7..3ad22ac87d0f 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -349,7 +349,15 @@ rec {
         // lib.genAttrs atBuildInputs (input: map mapRuntimeToSDK (args."${input}" or [ ]));
 
       mkCC = cc: cc.override {
-        bintools = cc.bintools.override { libc = sdk.Libsystem; };
+        bintools = cc.bintools.override {
+          libc = sdk.Libsystem;
+          # Override to update the bintools-wrapper with the requested deployment target and SDK.
+          stdenvNoCC = pkgs.stdenvNoCC.override (old: {
+            buildPlatform = old.buildPlatform // { inherit darwinMinVersion darwinSdkVersion; };
+            hostPlatform = old.hostPlatform // { inherit darwinMinVersion darwinSdkVersion; };
+            targetPlatform = old.targetPlatform // { inherit darwinMinVersion darwinSdkVersion; };
+          });
+        };
         libc = sdk.Libsystem;
       };
     in
