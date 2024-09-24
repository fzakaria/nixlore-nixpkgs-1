From: "Josh Spicer" <josh@joshspicer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update hackrf.nix
Date: Tue, 24 Sep 2024 04:15:59 +0000
Message-ID: <344118.patch.1e544cebfcfc@nixpkgs.nixlore.dev>
In-Reply-To: <344118@nixpkgs.nixlore.dev>
References: <344118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344118/commits/1e544cebfcfc8bd2d87830d9018ee94c53b5712f
X-GitHub-Login: joshspicer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make it clear that after enabling this setting, one needs to additionally update their user to become a member of this 'plugdev' group.

```
users.users.myUser = {
    isNormalUser = true;
    extraGroups = [
      "plugdev"
    ];
}
---
 nixos/modules/hardware/hackrf.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/hardware/hackrf.nix b/nixos/modules/hardware/hackrf.nix
index 7f03b765bbda..467fd71ff1b0 100644
--- a/nixos/modules/hardware/hackrf.nix
+++ b/nixos/modules/hardware/hackrf.nix
@@ -12,6 +12,7 @@ in
       description = ''
         Enables hackrf udev rules and ensures 'plugdev' group exists.
         This is a prerequisite to using HackRF devices without being root, since HackRF USB descriptors will be owned by plugdev through udev.
+        Ensure your user is a member of the 'plugdev' group after enabling.
       '';
     };
   };
