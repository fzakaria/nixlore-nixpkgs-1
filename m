From: "chris3k" <chris3k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplipWIthPlugin: curl for hplip-3.24.4-plugin.run returns error 403
Date: Fri, 21 Mar 2025 03:23:25 +0000
Message-ID: <391727.c2742151964@nixpkgs.nixlore.dev>
In-Reply-To: <391727@nixpkgs.nixlore.dev>
References: <391727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391727#issuecomment-2742151964
X-GitHub-Login: chris3k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this patch fixes the problem, but I am not sure if we want to hardcode user agent

```
diff --git a/pkgs/by-name/hp/hplip/package.nix b/pkgs/by-name/hp/hplip/package.nix
index 024369818..061f610b4 100644
--- a/pkgs/by-name/hp/hplip/package.nix
+++ b/pkgs/by-name/hp/hplip/package.nix
@@ -45,6 +45,7 @@ let
   plugin = fetchurl {
     url = "https://developers.hp.com/sites/default/files/${pname}-${version}-plugin.run";
     hash = "sha256-Hzxr3SVmGoouGBU2VdbwbwKMHZwwjWnI7P13Z6LQxao=";
+    curlOptsList = ["-A" "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/92.0.4515.159 Safari/537.36"];
   };
 
   hplipState = replaceVars ./hplip.state {

```
