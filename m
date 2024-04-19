From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] pcsclite: use lib.meta.availableOn for systemdSupport
Date: Fri, 19 Apr 2024 08:21:50 +0000
Message-ID: <305260.patch.4b0a16aad30d@nixpkgs.nixlore.dev>
In-Reply-To: <305260@nixpkgs.nixlore.dev>
References: <305260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305260/commits/4b0a16aad30dfc8a3f9d7847c0d0ef91fa3abf34
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pcsclite/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/pcsclite/default.nix b/pkgs/tools/security/pcsclite/default.nix
index f0e61ac6f9c3..b078ee737bd9 100644
--- a/pkgs/tools/security/pcsclite/default.nix
+++ b/pkgs/tools/security/pcsclite/default.nix
@@ -11,7 +11,7 @@
 , polkit
 , systemdLibs
 , dbusSupport ? stdenv.isLinux
-, systemdSupport ? stdenv.isLinux
+, systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs
 , udevSupport ? dbusSupport
 , libusb1
 , IOKit
