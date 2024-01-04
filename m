From: "maxhille" <maxhille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam games fail to launch
Date: Thu, 04 Jan 2024 11:09:46 +0000
Message-ID: <276755.c1876917635@nixpkgs.nixlore.dev>
In-Reply-To: <276755@nixpkgs.nixlore.dev>
References: <276755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276755#issuecomment-1876917635
X-GitHub-Login: maxhille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably the same issue here (steam fails to find dbus). It is a regression from https://github.com/NixOS/nixpkgs/pull/273068, as in if I apply this patch (removing `/tmp` - isolation), everything is fine as before.

```
diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
index d5b266cece37..1fab38c795e8 100644
--- a/pkgs/games/steam/fhsenv.nix
+++ b/pkgs/games/steam/fhsenv.nix
@@ -10,7 +10,7 @@

 # steamwebhelper deletes unrelated electron programs' singleton cookies from /tmp on startup:
 # https://github.com/ValveSoftware/steam-for-linux/issues/9121
-, privateTmp ? true # Whether to separate steam's /tmp from the host system
+, privateTmp ? false # Whether to separate steam's /tmp from the host system

 , withGameSpecificLibraries ? true # include game specific libraries
 }@args:
```

I fear the the original issue (https://github.com/ValveSoftware/steam-for-linux/issues/9121) would be introduced by this patch again, so for now I will just apply this locally for me.

@tejing1 Maybe you have an idea? Can we give the dbus-session to the isolated `/tmp` somehow? And for the short term, how can I toggle that boolean in my nixos config?
