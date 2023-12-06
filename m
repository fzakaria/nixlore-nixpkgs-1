From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy: setting configFile doesn't work
Date: Wed, 06 Dec 2023 20:20:52 +0000
Message-ID: <272532.c1843629159@nixpkgs.nixlore.dev>
In-Reply-To: <272532@nixpkgs.nixlore.dev>
References: <272532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272532#issuecomment-1843629159
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am pretty sure this documentation error has been introduced all the way back in #153147.

The option docs simply switched from `pkgs.writeText` to `pkgs.writeTextDir`, but forgot to wrap add a ` + /Caddyfile;` at the end.

And now we are somewhat stuck with behavior that expects it that way... sigh.

```diff
diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
index 497aa9ba956e..b4ccbb223a36 100644
--- a/nixos/modules/services/web-servers/caddy/default.nix
+++ b/nixos/modules/services/web-servers/caddy/default.nix
@@ -153,7 +153,7 @@ in
           root * /var/www/wordpress
           php_fastcgi unix//run/php/php-version-fpm.sock
           file_server
-        ''';
+        ''' + "/Caddyfile";
       '';
       description = lib.mdDoc ''
         Override the configuration file used by Caddy. By default,
```
