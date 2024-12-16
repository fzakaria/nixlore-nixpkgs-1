From: "Lenivaya" <danylo.osipchuk@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fix: add sourceProvenance to package definition
Date: Mon, 16 Dec 2024 17:48:38 +0000
Message-ID: <365656.patch.ce60f2fa3acd@nixpkgs.nixlore.dev>
In-Reply-To: <365656@nixpkgs.nixlore.dev>
References: <365656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365656/commits/ce60f2fa3acde2e1e0ca5a5cd79300fe1c3cd662
X-GitHub-Login: cureforpain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twitch-hls-client/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tw/twitch-hls-client/package.nix b/pkgs/by-name/tw/twitch-hls-client/package.nix
index 722d188063f0..c81c51fd9216 100644
--- a/pkgs/by-name/tw/twitch-hls-client/package.nix
+++ b/pkgs/by-name/tw/twitch-hls-client/package.nix
@@ -30,5 +30,6 @@ rustPlatform.buildRustPackage {
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ lenivaya ];
     mainProgram = "twitch-hls-client";
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
   };
 }
