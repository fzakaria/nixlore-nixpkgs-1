From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux-builder: remove DNS hack for libslirp
Date: Tue, 15 Apr 2025 19:20:06 +0000
Message-ID: <398952.patch.f90236a8f2c3@nixpkgs.nixlore.dev>
In-Reply-To: <398952@nixpkgs.nixlore.dev>
References: <398952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398952/commits/f90236a8f2c33cc8814428ac4cda1e77e43c2375
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libslirp DNS issues on MacOS are now fixed. The override to use 8.8.8.8
as DNS server for linux-builder is not needed anymore.

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 nixos/modules/profiles/nix-builder-vm.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/nixos/modules/profiles/nix-builder-vm.nix b/nixos/modules/profiles/nix-builder-vm.nix
index 1f5eff8f133f..439d7a4430f2 100644
--- a/nixos/modules/profiles/nix-builder-vm.nix
+++ b/nixos/modules/profiles/nix-builder-vm.nix
@@ -111,14 +111,6 @@ in
       };
     };
 
-    # DNS fails for QEMU user networking (SLiRP) on macOS.  See:
-    #
-    # https://github.com/utmapp/UTM/issues/2353
-    #
-    # This works around that by using a public DNS server other than the DNS
-    # server that QEMU provides (normally 10.0.2.3)
-    networking.nameservers = [ "8.8.8.8" ];
-
     # The linux builder is a lightweight VM for remote building; not evaluation.
     nix.channel.enable = false;
 
