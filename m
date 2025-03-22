From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems: Add arm-embedded-nano
Date: Sat, 22 Mar 2025 21:19:59 +0000
Message-ID: <392204.patch.57ec4f3128e3@nixpkgs.nixlore.dev>
In-Reply-To: <392204@nixpkgs.nixlore.dev>
References: <392204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392204/commits/57ec4f3128e381b500234a6b79e58c30ee27ccac
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newlib-nano variant of the arm-embedded stdenv.
---
 lib/systems/examples.nix         | 4 ++++
 pkgs/top-level/release-cross.nix | 1 +
 2 files changed, 5 insertions(+)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 223de50f67dd..1dd0f5950772 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -193,6 +193,10 @@ rec {
     config = "arm-none-eabi";
     libc = "newlib";
   };
+  arm-embedded-nano = {
+    config = "arm-none-eabi";
+    libc = "newlib-nano";
+  };
   armhf-embedded = {
     config = "arm-none-eabihf";
     libc = "newlib";
diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
index ded7924f146f..f4906de82f0a 100644
--- a/pkgs/top-level/release-cross.nix
+++ b/pkgs/top-level/release-cross.nix
@@ -248,6 +248,7 @@ in
   or1k = mapTestOnCross systems.examples.or1k embedded;
   avr = mapTestOnCross systems.examples.avr embedded;
   arm-embedded = mapTestOnCross systems.examples.arm-embedded embedded;
+  arm-embedded-nano = mapTestOnCross systems.examples.arm-embedded-nano embedded;
   armhf-embedded = mapTestOnCross systems.examples.armhf-embedded embedded;
   aarch64-embedded = mapTestOnCross systems.examples.aarch64-embedded embedded;
   aarch64be-embedded = mapTestOnCross systems.examples.aarch64be-embedded embedded;
