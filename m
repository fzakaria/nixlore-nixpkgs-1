From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/installation-device: make openssh settings a default
Date: Thu, 05 Sep 2024 12:36:24 +0000
Message-ID: <339786.patch.c945e4db5333@nixpkgs.nixlore.dev>
In-Reply-To: <339786@nixpkgs.nixlore.dev>
References: <339786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339786/commits/c945e4db53337a0bb71b593bf9a2f2689669fce3
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- as the comment above already indicates
- neither OpenSSH nor PermitRootLogin are really required for a working
  installation device, hence making it easier to change
---
 nixos/modules/profiles/installation-device.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
index 7e22d4b6b684..a4e5a4aac790 100644
--- a/nixos/modules/profiles/installation-device.nix
+++ b/nixos/modules/profiles/installation-device.nix
@@ -74,8 +74,8 @@ with lib;
     # installation device for head-less systems i.e. arm boards by manually
     # mounting the storage in a different system.
     services.openssh = {
-      enable = true;
-      settings.PermitRootLogin = "yes";
+      enable = mkDefault true;
+      settings.PermitRootLogin = mkDefault "yes";
     };
 
     # Enable wpa_supplicant, but don't start it by default.
