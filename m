From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonlight-qt: fix build on x86_64-darwin
Date: Sat, 23 Nov 2024 12:20:05 +0000
Message-ID: <358413.patch.06c549c36170@nixpkgs.nixlore.dev>
In-Reply-To: <358413@nixpkgs.nixlore.dev>
References: <358413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358413/commits/06c549c361708c68fb6fd1a253c19ce4feacf64e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

error: no member named 'aligned_alloc' in the global namespace
(cherry picked from commit e4c8127a4f91407dcdd89ffc6f59925441b5e8ce)
---
 pkgs/by-name/mo/moonlight-qt/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/mo/moonlight-qt/package.nix b/pkgs/by-name/mo/moonlight-qt/package.nix
index 08463c37ca9d..8b2d35b0ea62 100644
--- a/pkgs/by-name/mo/moonlight-qt/package.nix
+++ b/pkgs/by-name/mo/moonlight-qt/package.nix
@@ -19,6 +19,7 @@
   libxkbcommon,
   wayland,
   libdrm,
+  apple-sdk_11,
   nix-update-script,
 }:
 
@@ -69,6 +70,9 @@ stdenv.mkDerivation (finalAttrs: {
       qt6.qtwayland
       wayland
       libdrm
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      apple-sdk_11
     ];
 
   qmakeFlags = [ "CONFIG+=disable-prebuilts" ];
