From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stunnel: add optional mimalloc support
Date: Mon, 14 Oct 2024 04:14:01 +0000
Message-ID: <348424.patch.89a50c346780@nixpkgs.nixlore.dev>
In-Reply-To: <348424@nixpkgs.nixlore.dev>
References: <348424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348424/commits/89a50c346780ff7a209bf47632ee6440721ec1ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stunnel/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/st/stunnel/package.nix b/pkgs/by-name/st/stunnel/package.nix
index 32ee4383ee92..b055cc596fe6 100644
--- a/pkgs/by-name/st/stunnel/package.nix
+++ b/pkgs/by-name/st/stunnel/package.nix
@@ -6,6 +6,8 @@
 , stdenv
 , systemd
 , systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd
+, mimalloc
+, mimallocSupport ? false
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -27,6 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
   ] ++ lib.optionals systemdSupport [
     systemd
+  ] ++ lib.optionals mimallocSupport [
+    mimalloc
   ];
 
   configureFlags = [
