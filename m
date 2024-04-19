From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] pcsc-tools: use lib.meta.availableOn for systemdSupport
Date: Fri, 19 Apr 2024 08:21:49 +0000
Message-ID: <305260.patch.132f097b479e@nixpkgs.nixlore.dev>
In-Reply-To: <305260@nixpkgs.nixlore.dev>
References: <305260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305260/commits/132f097b479e132f6d8127c6acc9998676e5d1f9
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pcsc-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/pcsc-tools/default.nix b/pkgs/tools/security/pcsc-tools/default.nix
index 29d4562d47c5..d2cb57bd485f 100644
--- a/pkgs/tools/security/pcsc-tools/default.nix
+++ b/pkgs/tools/security/pcsc-tools/default.nix
@@ -7,7 +7,7 @@
 , makeWrapper
 , pkg-config
 , wrapGAppsHook
-, systemdSupport ? stdenv.isLinux, systemd
+, systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd, systemd
 , dbusSupport ? stdenv.isLinux, dbus
 , pcsclite
 , PCSC
