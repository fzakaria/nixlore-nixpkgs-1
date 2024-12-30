From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] treewide/nixos: remove `with lib;` part 9
Date: Mon, 30 Dec 2024 14:29:02 +0000
Message-ID: <361257.r2525612783@nixpkgs.nixlore.dev>
In-Reply-To: <361257@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257#pullrequestreview-2525612783
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I looked through all the diff and didn't find any false positives, LGTM!

For double checking I ran a script that filters out the `lib` (and whitespace) changes, this was the only result:
```diff
diff --git a/nixos/modules/services/networking/tinyproxy.nix b/nixos/modules/services/networking/tinyproxy.nix
index 6e07c6a541e9..dd827d7f55f5 100644
--- a/nixos/modules/services/networking/tinyproxy.nix
+++ b/nixos/modules/services/networking/tinyproxy.nix
@@ -1,16 +1,13 @@
-    mkValueString ? mkValueStringDefault {}
+    mkValueString ? lib.generators.mkValueStringDefault {}
```

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
