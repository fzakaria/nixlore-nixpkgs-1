From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/murmur: support setting custom stateDir, user and group
Date: Mon, 28 Oct 2024 19:11:50 +0000
Message-ID: <348534.c2442415367@nixpkgs.nixlore.dev>
In-Reply-To: <348534@nixpkgs.nixlore.dev>
References: <348534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348534#issuecomment-2442415367
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the trailing slash there are no more DENIED messages in the nixosTests.mumble's log.

```diff
diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
index ef1dcde16748..3d8a5ca96298 100644
--- a/nixos/modules/services/networking/murmur.nix
+++ b/nixos/modules/services/networking/murmur.nix
@@ -414,7 +414,7 @@ in
         r ${config.environment.etc."lsb-release".source},
         owner rwk ${cfg.stateDir}/murmur.sqlite,
         owner rw ${cfg.stateDir}/murmur.sqlite-journal,
-        owner r ${cfg.stateDir},
+        owner r ${cfg.stateDir}/,
         r /run/murmur/murmurd.pid,
         r /run/murmur/murmurd.ini,
         r ${configFile},
```
