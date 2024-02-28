From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] emacspeak: set meta.broken
Date: Wed, 28 Feb 2024 00:58:28 +0000
Message-ID: <291953.patch.bfca69f9d4ea@nixpkgs.nixlore.dev>
In-Reply-To: <291953@nixpkgs.nixlore.dev>
References: <291953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291953/commits/bfca69f9d4ea4f901066938635efa343531ca180
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emacspeak/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/em/emacspeak/package.nix b/pkgs/by-name/em/emacspeak/package.nix
index 14f52f9b09db..11631f30123f 100644
--- a/pkgs/by-name/em/emacspeak/package.nix
+++ b/pkgs/by-name/em/emacspeak/package.nix
@@ -61,5 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "emacspeak";
     maintainers = with lib.maintainers; [ AndersonTorres ];
     platforms = lib.platforms.linux;
+    # Emacspeak requires a minimal Emacs version; let's use the broken flag
+    broken = lib.versionOlder (lib.getVersion emacs) "28.2";
   };
 })
