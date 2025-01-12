From: "Anna Aurora" <anna@annaaurora.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/meme-bingo-web: harden
Date: Sun, 12 Jan 2025 20:27:21 +0000
Message-ID: <373278.patch.4d2bb49e75e0@nixpkgs.nixlore.dev>
In-Reply-To: <373278@nixpkgs.nixlore.dev>
References: <373278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373278/commits/4d2bb49e75e0f6bbf5de394b3665bea3c9d7bdb4
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/meme-bingo-web.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/web-apps/meme-bingo-web.nix b/nixos/modules/services/web-apps/meme-bingo-web.nix
index 7573e325e860..5bda9afcf88d 100644
--- a/nixos/modules/services/web-apps/meme-bingo-web.nix
+++ b/nixos/modules/services/web-apps/meme-bingo-web.nix
@@ -89,6 +89,9 @@ in
         InaccessiblePaths = [
           "/dev/shm"
           "/sys"
+          "/run/dbus"
+          "/run/user"
+          "/run/nscd"
         ];
         LockPersonality = true;
         PrivateDevices = true;
@@ -124,6 +127,8 @@ in
         RemoveIPC = true;
         NoNewPrivileges = true;
         MemoryDenyWriteExecute = true;
+        ExecPaths = [ "/nix/store" ];
+        NoExecPaths = [ "/" ];
       };
     };
   };
