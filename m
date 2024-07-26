From: "Michael Bishop" <cleverca22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: fix systemd when systemd-boot is disabled
Date: Fri, 26 Jul 2024 23:54:27 +0000
Message-ID: <330296.patch.ed16d1a78fb8@nixpkgs.nixlore.dev>
In-Reply-To: <330296@nixpkgs.nixlore.dev>
References: <330296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330296/commits/ed16d1a78fb8643d91aa646f47b796c34117cd06
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index bb6fcc1d38ce..eed20f6469b2 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -113,7 +113,11 @@ let
       "sleep.target"
       "hybrid-sleep.target"
       "systemd-hibernate.service"
+      ] ++ optionals cfg.package.withBootloader [
       "systemd-hibernate-clear.service"
+      "systemd-bootctl@.service"
+      "systemd-bootctl.socket"
+      ] ++ [
       "systemd-hybrid-sleep.service"
       "systemd-suspend.service"
       "systemd-suspend-then-hibernate.service"
@@ -139,11 +143,9 @@ let
       "systemd-ask-password-wall.service"
 
       # Varlink APIs
-      "systemd-bootctl@.service"
-      "systemd-bootctl.socket"
       "systemd-creds@.service"
       "systemd-creds.socket"
-    ] ++ lib.optional cfg.package.withTpm2Tss [
+    ] ++ lib.optional (cfg.package.withBootloader && cfg.package.withTpm2Tss) [
       "systemd-pcrlock@.service"
       "systemd-pcrlock.socket"
     ] ++ [
