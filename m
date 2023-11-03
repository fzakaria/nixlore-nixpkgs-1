From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] darwin.apple_sdk_11_0.stdenv: propagate SDK to bintools
Date: Fri, 03 Nov 2023 03:44:31 +0000
Message-ID: <265139.patch.7320cde858cb@nixpkgs.nixlore.dev>
In-Reply-To: <265139@nixpkgs.nixlore.dev>
References: <265139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265139/commits/7320cde858cb8b485de3f9c240762ac256b80c9c
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The deployment target and SDK version is set in the bintools-wrapper.
While not having the correct SDK is mostly harmless, failing to
propagate it results in x86_64-darwin applications built with the 11.0
SDK that fail to support dark mode on macOS releases supporting it.
---
 pkgs/os-specific/darwin/apple-sdk-11.0/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
index fe0d0ca63ea9..f375a24f3ff6 100644
--- a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
+++ b/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
@@ -54,7 +54,16 @@ let
     if stdenv.isAarch64 then cc
     else
       cc.override {
-        bintools = stdenv.cc.bintools.override { libc = packages.Libsystem; };
+        bintools = stdenv.cc.bintools.override {
+          # Override to update the bintools-wrapper with the requested deployment target and SDK.
+          stdenvNoCC = stdenvNoCC.override (old: {
+            targetPlatform = old.targetPlatform // {
+              darwinMinVersion = "10.12";
+              darwinSdkVersion = "11.0";
+            };
+          });
+          libc = packages.Libsystem;
+        };
         libc = packages.Libsystem;
       };
 
