From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] overrideSDK: fix on `aarch64-darwin`
Date: Fri, 06 Sep 2024 16:00:31 +0000
Message-ID: <340131.patch.f69ba1fed572@nixpkgs.nixlore.dev>
In-Reply-To: <340131@nixpkgs.nixlore.dev>
References: <340131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340131/commits/f69ba1fed57221a424f9e25ee341238b6c99cc3f
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t want to talk about it.

Fixes QEMU.
---
 pkgs/stdenv/darwin/override-sdk.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/stdenv/darwin/override-sdk.nix b/pkgs/stdenv/darwin/override-sdk.nix
index d24c118cc668..50ebb814522c 100644
--- a/pkgs/stdenv/darwin/override-sdk.nix
+++ b/pkgs/stdenv/darwin/override-sdk.nix
@@ -66,6 +66,12 @@ let
         original = pkgs.darwin.apple_sdk.Libsystem;
         replacement = sdk.Libsystem;
       }
+      # This is different to `pkgs.darwin.apple_sdk.Libsystem` on `aarch64-darwin`.
+      # Isn’t that neat? I think that’s neat. Don’t do macOS SDKs like this.
+      {
+        original = pkgs.darwin.Libsystem;
+        replacement = sdk.Libsystem;
+      }
       # Make sure darwin.CF is mapped to the correct version for the SDK.
       {
         original = pkgs.darwin.CF;
