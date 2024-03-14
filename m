From: "Marian Hammer" <marian.hammer@meetwise.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] systemd: add switch to disable fallback ntp server
Date: Thu, 14 Mar 2024 16:18:42 +0000
Message-ID: <295927.patch.d25ec17a6fe5@nixpkgs.nixlore.dev>
In-Reply-To: <295927@nixpkgs.nixlore.dev>
References: <295927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295927/commits/d25ec17a6fe5428296ba09ae11e95cb0fd8d358a
X-GitHub-Login: emhamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 631dd2a86a5e..be661b780022 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -102,6 +102,7 @@
 , withRepart ? true
 , withDocumentation ? true
 , withEfi ? stdenv.hostPlatform.isEfi
+, withFallbackNtpServers ? true
 , withFido2 ? true
   # conflicts with the NixOS /etc management
 , withFirstboot ? false
@@ -756,6 +757,11 @@ stdenv.mkDerivation (finalAttrs: {
         '';
     in
     ''
+      mesonFlagsArray+=(-Dntp-servers="${
+        if withFallbackNtpServers
+        then "0.nixos.pool.ntp.org 1.nixos.pool.ntp.org 2.nixos.pool.ntp.org 3.nixos.pool.ntp.org"
+        else ""
+      }")
       export LC_ALL="en_US.UTF-8";
 
       ${lib.concatStringsSep "\n" (lib.flatten (map mkSubstitute binaryReplacements))}
