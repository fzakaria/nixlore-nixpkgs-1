From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] systemd: remove some redundancy on mesonFlags
Date: Fri, 24 Nov 2023 11:39:36 +0000
Message-ID: <269620.patch.b11fdb997b11@nixpkgs.nixlore.dev>
In-Reply-To: <269620@nixpkgs.nixlore.dev>
References: <269620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269620/commits/b11fdb997b114d065ba9a62abcf12978ae91b566
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix | 24 +++++++++-------------
 1 file changed, 10 insertions(+), 14 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 4e58972e4ba6..6c91b0fbf026 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -552,20 +552,16 @@ stdenv.mkDerivation (finalAttrs: {
   ] ++ lib.optionals (withShellCompletions == false) [
     (lib.mesonOption "bashcompletiondir" "no")
     (lib.mesonOption "zshcompletiondir" "no")
-  ] ++ lib.optionals (!withNss) [
-    (lib.mesonBool "nss-myhostname" false)
-    (lib.mesonBool "nss-mymachines" false)
-    (lib.mesonBool "nss-resolve" false)
-    (lib.mesonBool "nss-systemd" false)
-  ] ++ lib.optionals withLibBPF [
-    (lib.mesonBool "bpf-framework" true)
-  ] ++ lib.optionals withTpm2Tss [
-    (lib.mesonBool "tpm2" true)
-  ] ++ lib.optionals (!withUtmp) [
-    (lib.mesonBool "utmp" false)
-  ] ++ lib.optionals stdenv.hostPlatform.isMusl [
-    (lib.mesonBool "gshadow" false)
-    (lib.mesonBool "idn" false)
+
+    (lib.mesonBool "nss-myhostname" withNss)
+    (lib.mesonBool "nss-mymachines" withNss)
+    (lib.mesonBool "nss-resolve" withNss)
+    (lib.mesonBool "nss-systemd" withNss)
+    (lib.mesonBool "bpf-framework" withLibBPF)
+    (lib.mesonBool "tpm2" withTpm2Tss)
+    (lib.mesonBool "utmp" withUtmp)
+    (lib.mesonBool "gshadow" (!stdenv.hostPlatform.isMusl))
+    (lib.mesonBool "idn" (!stdenv.hostPlatform.isMusl))
   ] ++ lib.optionals withKmod [
     (lib.mesonBool "kmod" true)
     (lib.mesonOption "kmod-path" "${kmod}/bin/kmod")
