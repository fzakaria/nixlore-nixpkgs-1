From: "harrys522" <hsackman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] make xnode sudoer
Date: Mon, 05 Aug 2024 04:06:37 +0000
Message-ID: <332392.patch.437ad5ed4b8f@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/437ad5ed4b8f796b6160f6a8b521c5ff8ad03f7e
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 packages/iso.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/packages/iso.nix b/packages/iso.nix
index c3b09108df85..c29e07723144 100644
--- a/packages/iso.nix
+++ b/packages/iso.nix
@@ -48,6 +48,7 @@ let
             isNormalUser = true;
             password = "xnode";
             openssh.authorizedKeys.keys = [ sshPubKey ]; # Inject a key from environment or through --args
+            extraGroups = [ "wheel" ];
           };
         };
       };
