From: "Jeremy Baxter" <jeremy@baxters.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/oink: restart oink.service on failure
Date: Mon, 19 May 2025 06:57:42 +0000
Message-ID: <408622.patch.c7ac6cf8e5df@nixpkgs.nixlore.dev>
In-Reply-To: <408622@nixpkgs.nixlore.dev>
References: <408622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408622/commits/c7ac6cf8e5df1fd099a00a4532941c4b45cd2990
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/oink.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/networking/oink.nix b/nixos/modules/services/networking/oink.nix
index e98c1690ee52..5c76a7de5036 100644
--- a/nixos/modules/services/networking/oink.nix
+++ b/nixos/modules/services/networking/oink.nix
@@ -85,6 +85,10 @@ in
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
       script = "${cfg.package}/bin/oink -c ${oinkConfig}";
+      serviceConfig = {
+        Restart = "on-failure";
+        RestartSec = "10";
+      };
     };
   };
 }
