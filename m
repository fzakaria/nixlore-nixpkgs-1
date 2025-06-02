From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flake: Add libs
Date: Mon, 02 Jun 2025 11:14:42 +0000
Message-ID: <413205.patch.3e39647ac110@nixpkgs.nixlore.dev>
In-Reply-To: <413205@nixpkgs.nixlore.dev>
References: <413205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413205/commits/3e39647ac1100b93dfebbdca570fccb4d1847913
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/flake.nix b/flake.nix
index 3bd0a48a5cce..129bc5963840 100644
--- a/flake.nix
+++ b/flake.nix
@@ -20,6 +20,24 @@
       );
     in
     {
+      /**
+        The Nixpkgs repository/flake houses multiple components that provide functions.
+
+        These include the Nixpkgs `lib` library, with a larger number of functions for various purposes, as well as the `nixpkgs` (TBD) and `nixos` libraries whose main purpose is to provide configurability for those respective components.
+       */
+      # This attribute set is intentionally not extensible. Its purpose is not dependency injection.
+      libs = {
+        /**
+          [The Nixpkgs library](https://nixos.org/manual/nixpkgs/unstable/#id-1.4)
+         */
+        lib = import ./lib;
+
+        /**
+          Entrypoints into [NixOS](https://nixos.org/manual/nixos/unstable/), including [`runTest`](https://nixos.org/manual/nixos/unstable/#sec-call-nixos-test-outside-nixos).
+        */
+        nixos = import ./nixos/lib { };
+      };
+
       /**
         `nixpkgs.lib` is a combination of the [Nixpkgs library](https://nixos.org/manual/nixpkgs/unstable/#id-1.4), and other attributes
         that are _not_ part of the Nixpkgs library, but part of the Nixpkgs flake:
