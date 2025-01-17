From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/mediamtx: restart service on failure
Date: Fri, 17 Jan 2025 16:36:34 +0000
Message-ID: <374588.patch.957b2731757f@nixpkgs.nixlore.dev>
In-Reply-To: <374588@nixpkgs.nixlore.dev>
References: <374588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374588/commits/957b2731757ffcde9c5e7984ea83ef39f096dded
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/video/mediamtx.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/video/mediamtx.nix b/nixos/modules/services/video/mediamtx.nix
index 054e30b75e5a..b372d966226f 100644
--- a/nixos/modules/services/video/mediamtx.nix
+++ b/nixos/modules/services/video/mediamtx.nix
@@ -66,6 +66,7 @@ in
         Group = "mediamtx";
         SupplementaryGroups = lib.mkIf cfg.allowVideoAccess "video";
         ExecStart = "${cfg.package}/bin/mediamtx /etc/mediamtx.yaml";
+        Restart = "always";
       };
     };
   };
