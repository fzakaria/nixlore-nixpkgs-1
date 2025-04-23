From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ollama: fix tests in darwin sandbox
Date: Wed, 23 Apr 2025 19:40:37 +0000
Message-ID: <401214.patch.d050496fb8da@nixpkgs.nixlore.dev>
In-Reply-To: <401214@nixpkgs.nixlore.dev>
References: <401214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401214/commits/d050496fb8da9cf8984f797a63e7b4fa5ab04126
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closes https://github.com/NixOS/nixpkgs/issues/345333
---
 pkgs/by-name/ol/ollama/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index d2aac371a353..9eddd2717509 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -239,6 +239,12 @@ goBuild (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
+  # required for github.com/ollama/ollama/detect's tests
+  sandboxProfile = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    (allow file-read* (subpath "/System/Library/Extensions"))
+    (allow iokit-open (iokit-user-client-class "AGXDeviceUserClient"))
+  '';
+
   passthru = {
     tests =
       {
