From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/traceroute: use lib.getExe
Date: Tue, 19 Nov 2024 10:04:16 +0000
Message-ID: <357214.patch.670f76a1e6a7@nixpkgs.nixlore.dev>
In-Reply-To: <357214@nixpkgs.nixlore.dev>
References: <357214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357214/commits/670f76a1e6a7ff220b779ba87edf495464e2660c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a6ee554a67d563c96134fd7b3797552c72113b68)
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
