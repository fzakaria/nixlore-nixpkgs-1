From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.rerun-sdk: fix -liconv on darwin
Date: Sat, 30 Mar 2024 02:05:33 +0000
Message-ID: <300142.patch.48368865bcc9@nixpkgs.nixlore.dev>
In-Reply-To: <300142@nixpkgs.nixlore.dev>
References: <300142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300142/commits/48368865bcc908bbb39bf298d31fae8fe2ee9b30
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cf. https://hydra.nixos.org/build/254442092/nixlog/1
---
 pkgs/development/python-modules/rerun-sdk/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/rerun-sdk/default.nix b/pkgs/development/python-modules/rerun-sdk/default.nix
index 6ab9c8a758a0..30cba3cd700d 100644
--- a/pkgs/development/python-modules/rerun-sdk/default.nix
+++ b/pkgs/development/python-modules/rerun-sdk/default.nix
@@ -12,6 +12,7 @@
   typing-extensions,
   pytestCheckHook,
   python,
+  libiconv,
 }:
 
 buildPythonPackage {
@@ -27,6 +28,10 @@ buildPythonPackage {
     rustPlatform.maturinBuildHook
   ];
 
+  buildInputs = [
+    libiconv # No-op on Linux, necessary on Darwin.
+  ];
+
   propagatedBuildInputs = [
     attrs
     numpy
