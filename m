From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/traceroute: use lib.getExe
Date: Mon, 18 Nov 2024 15:29:43 +0000
Message-ID: <356994.patch.a6ee554a67d5@nixpkgs.nixlore.dev>
In-Reply-To: <356994@nixpkgs.nixlore.dev>
References: <356994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356994/commits/a6ee554a67d563c96134fd7b3797552c72113b68
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/traceroute.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/traceroute.nix b/nixos/modules/programs/traceroute.nix
index 0864dbe79db6..7a010058eba9 100644
--- a/nixos/modules/programs/traceroute.nix
+++ b/nixos/modules/programs/traceroute.nix
@@ -20,7 +20,7 @@ in {
       owner = "root";
       group = "root";
       capabilities = "cap_net_raw+p";
-      source = "${pkgs.traceroute}/bin/traceroute";
+      source = lib.getExe pkgs.traceroute;
     };
   };
 }
