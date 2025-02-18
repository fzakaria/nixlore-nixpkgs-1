From: =?utf-8?q?Martin_Ha=CC=88cker?= <mhaecker@mac.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] mumble: fix build against poco 1.14.1
Date: Tue, 18 Feb 2025 18:27:03 +0000
Message-ID: <383163.patch.00e7e2644c91@nixpkgs.nixlore.dev>
In-Reply-To: <383163@nixpkgs.nixlore.dev>
References: <383163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383163/commits/00e7e2644c915578b50743b04846e5619d0e6362
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mumble/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
index 43f91c227027..3205630ce61c 100644
--- a/pkgs/applications/networking/mumble/default.nix
+++ b/pkgs/applications/networking/mumble/default.nix
@@ -13,6 +13,7 @@
   protobuf,
   speex,
   libcap,
+  utf8proc,
   alsa-lib,
   python3,
   rnnoise,
@@ -99,6 +100,7 @@ let
           qt5.qtsvg
           rnnoise
           speex
+          utf8proc
         ]
         ++ lib.optional (!jackSupport) alsa-lib
         ++ lib.optional jackSupport libjack2
