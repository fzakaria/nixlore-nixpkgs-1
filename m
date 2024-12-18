From: "Jordan Doyle" <jordan@doyle.la>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/soju: remove default db definition from generated config
Date: Wed, 18 Dec 2024 02:40:19 +0000
Message-ID: <366042.patch.2350c95fa5dc@nixpkgs.nixlore.dev>
In-Reply-To: <366042@nixpkgs.nixlore.dev>
References: <366042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366042/commits/2350c95fa5dc98c421d3bfcbabe051b5f42c5c4f
X-GitHub-Login: w4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In older versions of Soju, it was possible to override this value however
setting `db` in `extraConfig` now results in an error during start:

```
Dec 18 02:21:14 bnc soju[4107]: 2024/12/18 02:21:14 failed to load config file: line 10, directive "db": directive must not be specified more than once
```

The [soju documentation] states that opening an sqlite database in the
working directory is the default functionality if `db` isn't specified

[soju documentation]: https://codeberg.org/emersion/soju/src/commit/a30cda74061414b7d829a41eff7b47ee2e5560c3/doc/soju.1.scd#L139
---
 nixos/modules/services/networking/soju.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/soju.nix b/nixos/modules/services/networking/soju.nix
index 808c708163b2..ec7e4828e225 100644
--- a/nixos/modules/services/networking/soju.nix
+++ b/nixos/modules/services/networking/soju.nix
@@ -18,7 +18,6 @@ let
     ${listenCfg}
     hostname ${cfg.hostName}
     ${tlsCfg}
-    db sqlite3 ${stateDir}/soju.db
     ${logCfg}
     http-origin ${concatStringsSep " " cfg.httpOrigins}
     accept-proxy-ip ${concatStringsSep " " cfg.acceptProxyIP}
@@ -137,6 +136,7 @@ in
         ExecStart = "${cfg.package}/bin/soju -config ${configFile}";
         StateDirectory = "soju";
         RuntimeDirectory = "soju";
+        WorkingDirectory = stateDir;
       };
     };
   };
