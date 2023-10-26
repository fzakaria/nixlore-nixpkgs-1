From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] bind: restart trigger on confFile
Date: Thu, 26 Oct 2023 07:10:30 +0000
Message-ID: <263517.patch.ab3bd9cad988@nixpkgs.nixlore.dev>
In-Reply-To: <263517@nixpkgs.nixlore.dev>
References: <263517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263517/commits/ab3bd9cad988437eba7e1ddc6223417141479b6f
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/bind.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index 7eaaaf37f14f..5f319b39d769 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -277,6 +277,8 @@ in
         ExecStop = "${bindPkg.out}/sbin/rndc -k '/etc/bind/rndc.key' stop";
       };
 
+      restartTriggers = [ confFile ];
+
       unitConfig.Documentation = "man:named(8)";
     };
   };
