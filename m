From: "jcouyang" <jcouyang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] synology-drive-client: 3.4.0-15724 -> 3.5.0-16084
Date: Sat, 20 Apr 2024 04:05:48 +0000
Message-ID: <303511.r2013016122@nixpkgs.nixlore.dev>
In-Reply-To: <303511@nixpkgs.nixlore.dev>
References: <303511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303511#pullrequestreview-2013016122
X-GitHub-Login: jcouyang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested on m2 mac the binary is working 👍 
can you pls also add aarch64-darwin to system?
```diff
--- a/pkgs/applications/networking/synology-drive-client/default.nix
+++ b/pkgs/applications/networking/synology-drive-client/default.nix
@@ -10,7 +10,7 @@ let
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.unfree;
     maintainers = with maintainers; [ jcouyang MoritzBoehme ];
-    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];
     mainProgram = "synology-drive";
   };
   passthru.updateScript = writeScript "update-synology-drive-client" ''
```

Reviewed-by: jcouyang <jcouyang@users.noreply.github.com>
