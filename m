From: "test" <lunaticare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] fix
Date: Sat, 14 Dec 2024 17:34:12 +0000
Message-ID: <365221.patch.976cb356e012@nixpkgs.nixlore.dev>
In-Reply-To: <365221@nixpkgs.nixlore.dev>
References: <365221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365221/commits/976cb356e012aa7a6d20fa01998b62d0dc64236c
X-GitHub-Login: lunaticare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26b3134c0623..9b871a4f7580 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3549,6 +3549,14 @@ with pkgs;
   gnupg24 = callPackage ../tools/security/gnupg/24.nix {
     pinentry = if stdenv.hostPlatform.isDarwin then pinentry_mac else pinentry-gtk2;
   };
+
+    libassuan_3_0 = callPackage ../by-name/li/libassuan/3.0.nix { };
+
+  gnupg25 = callPackage ../tools/security/gnupg/25.nix {
+    libassuan = libassuan_3_0;
+    pinentry = if stdenv.hostPlatform.isDarwin then pinentry_mac else pinentry-gtk2;
+  };
+
   gnupg = gnupg24;
 
   gnuplot = libsForQt5.callPackage ../tools/graphics/gnuplot {
