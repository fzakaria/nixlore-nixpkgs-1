From: "Alex Winter" <git@alexwinter.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sdrplay: disable telemetry
Date: Sat, 05 Oct 2024 17:32:31 +0000
Message-ID: <346704.patch.69f15c816816@nixpkgs.nixlore.dev>
In-Reply-To: <346704@nixpkgs.nixlore.dev>
References: <346704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346704/commits/69f15c816816bbb3f4cb09cdc736e1ac5b561e6f
X-GitHub-Login: lxwntr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/sdrplay.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/sdrplay.nix b/nixos/modules/services/misc/sdrplay.nix
index d56b1e4124d6..d3e15c5e5e5c 100644
--- a/nixos/modules/services/misc/sdrplay.nix
+++ b/nixos/modules/services/misc/sdrplay.nix
@@ -30,6 +30,7 @@ with lib;
       };
     };
     services.udev.packages = [ pkgs.sdrplay ];
-
+    # Disable telemetry
+    networking.hosts = { "0.0.0.0" = [ "api.sdrplay.com" ]; };
   };
 }
