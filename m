From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syslinux: disable PIE hardening
Date: Fri, 03 Jan 2025 12:50:10 +0000
Message-ID: <370581.patch.3c8370ea18a2@nixpkgs.nixlore.dev>
In-Reply-To: <370581@nixpkgs.nixlore.dev>
References: <370581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370581/commits/3c8370ea18a2f9ecb98e5087e2d8f8da4376e372
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syslinux/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sy/syslinux/package.nix b/pkgs/by-name/sy/syslinux/package.nix
index 9e2e10f061bc..62a013f41394 100644
--- a/pkgs/by-name/sy/syslinux/package.nix
+++ b/pkgs/by-name/sy/syslinux/package.nix
@@ -83,6 +83,7 @@ stdenv.mkDerivation {
 
   hardeningDisable = [
     "pic"
+    "pie" # MBR gets too big with PIE
     "stackprotector"
     "fortify"
   ];
