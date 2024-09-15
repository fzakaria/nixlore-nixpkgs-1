From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: fix building for musl with GCC 14
Date: Sun, 15 Sep 2024 10:22:09 +0000
Message-ID: <342035.patch.6dc5551b9a94@nixpkgs.nixlore.dev>
In-Reply-To: <342035@nixpkgs.nixlore.dev>
References: <342035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342035/commits/6dc5551b9a94b5435519aef57c4c7458bbcf9c16
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 5fdb66011ed3..e1d681b1a5cd 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -266,6 +266,7 @@ stdenv.mkDerivation (finalAttrs: {
       (musl-patches + "/0018-pass-correct-parameters-to-getdents64.patch")
       (musl-patches + "/0019-Adjust-for-musl-headers.patch")
       (musl-patches + "/0020-test-bus-error-strerror-is-assumed-to-be-GNU-specifi.patch")
+      (musl-patches + "/0021-errno-util-Make-STRERROR-portable-for-musl.patch")
       (musl-patches + "/0022-sd-event-Make-malloc_trim-conditional-on-glibc.patch")
       (musl-patches + "/0023-shared-Do-not-use-malloc_info-on-musl.patch")
       (musl-patches + "/0024-avoid-missing-LOCK_EX-declaration.patch")
