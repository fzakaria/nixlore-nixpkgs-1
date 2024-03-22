From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: nginx: setting `forceSSL` and `listen` can be silently weird
Date: Fri, 22 Mar 2024 19:00:04 +0000
Message-ID: <293897.c2015729836@nixpkgs.nixlore.dev>
In-Reply-To: <293897@nixpkgs.nixlore.dev>
References: <293897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293897#issuecomment-2015729836
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check this variant:
```diff
diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 93b1a3fdfadd..7a149538fbef 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -375,6 +375,7 @@ let
       in ''
         ${optionalString vhost.forceSSL ''
           server {
+            ${concatMapStringsSep "\n" listenString hostListen}
             ${concatMapStringsSep "\n" listenString redirectListen}

             server_name ${vhost.serverName} ${concatStringsSep " " vhost.serverAliases};

```
