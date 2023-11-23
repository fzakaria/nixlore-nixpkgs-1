From: "Diego B. Fernandez" <2291571+diegobfernandez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGraalvmNativeImage: Set maximum page size to 64K on aarch64-linux
Date: Thu, 23 Nov 2023 23:41:16 +0000
Message-ID: <269522.patch.8ac4d38ad99f@nixpkgs.nixlore.dev>
In-Reply-To: <269522@nixpkgs.nixlore.dev>
References: <269522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269522/commits/8ac4d38ad99f9b1c7205951b5f19864c87aff3b8
X-GitHub-Login: diegobfernandez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-graalvm-native-image/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/build-graalvm-native-image/default.nix b/pkgs/build-support/build-graalvm-native-image/default.nix
index 6a5e82427f7b..4b4d5770a1f8 100644
--- a/pkgs/build-support/build-graalvm-native-image/default.nix
+++ b/pkgs/build-support/build-graalvm-native-image/default.nix
@@ -11,6 +11,7 @@
   # except in special cases. In most cases, use extraNativeBuildArgs instead
 , nativeImageBuildArgs ? [
     (lib.optionalString stdenv.isDarwin "-H:-CheckToolchain")
+    (lib.optionalString (stdenv.isLinux && stdenv.isAarch64) "-H:PageSize=64K")
     "-H:Name=${executable}"
     "-march=compatibility"
     "--verbose"
