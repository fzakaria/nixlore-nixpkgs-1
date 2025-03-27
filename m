From: =?utf-8?q?Alexander_Aleksandrovi=C4=8D_Klimov?= <alexander.klimov@icinga.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icinga2-agent: build without perfdata writers
Date: Thu, 27 Mar 2025 10:17:08 +0000
Message-ID: <393674.patch.3b49501eb88d@nixpkgs.nixlore.dev>
In-Reply-To: <393674@nixpkgs.nixlore.dev>
References: <393674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393674/commits/3b49501eb88dbf736e5b3d1505715a5ffa1d3e39
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

they seem pretty useless given DB outputs are already disabled.
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fe790da3b7bb..74b6cde6609d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11271,6 +11271,7 @@ with pkgs;
     withMysql = false;
     withNotification = false;
     withIcingadb = false;
+    withPerfdata = false;
   };
 
   nagiosPlugins = recurseIntoAttrs (callPackages ../servers/monitoring/nagios-plugins { });
