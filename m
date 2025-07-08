From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] micronucleus: fix darwin build
Date: Tue, 08 Jul 2025 15:45:55 +0000
Message-ID: <423518.patch.91ec8ec282dd@nixpkgs.nixlore.dev>
In-Reply-To: <423518@nixpkgs.nixlore.dev>
References: <423518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423518/commits/91ec8ec282dd0726bfc836e8fcba807ed0104682
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/micronucleus/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mi/micronucleus/package.nix b/pkgs/by-name/mi/micronucleus/package.nix
index 9e3298816a11..e91173ddbba3 100644
--- a/pkgs/by-name/mi/micronucleus/package.nix
+++ b/pkgs/by-name/mi/micronucleus/package.nix
@@ -21,6 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   makeFlags = [
     "CC=${stdenv.cc.targetPrefix}cc"
     "STATIC="
+    "PCPATH=${libusb-compat-0_1.dev}/lib/pkgconfig/libusb.pc" # darwin specific
   ];
 
   installPhase = ''
