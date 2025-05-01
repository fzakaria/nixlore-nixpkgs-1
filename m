From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox: disable crash reporter support on loongarch64-linux
Date: Thu, 01 May 2025 23:36:57 +0000
Message-ID: <403489.patch.dc785b3bcc5f@nixpkgs.nixlore.dev>
In-Reply-To: <403489@nixpkgs.nixlore.dev>
References: <403489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403489/commits/dc785b3bcc5f6d4995c06a846fe228878af046c0
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox/common.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index f2692a647c97..45c19bef9318 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -151,7 +151,10 @@ in
   # Set to `!privacySupport` or `false`.
 
   crashreporterSupport ?
-    !privacySupport && !stdenv.hostPlatform.isRiscV && !stdenv.hostPlatform.isMusl,
+    !privacySupport
+    && !stdenv.hostPlatform.isLoongArch64
+    && !stdenv.hostPlatform.isRiscV
+    && !stdenv.hostPlatform.isMusl,
   curl,
   geolocationSupport ? !privacySupport,
   googleAPISupport ? geolocationSupport,
