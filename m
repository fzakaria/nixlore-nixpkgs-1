From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: Remove "http://" prefix from default log file definition
Date: Thu, 09 May 2024 21:01:14 +0000
Message-ID: <309908.c2103413706@nixpkgs.nixlore.dev>
In-Reply-To: <309908@nixpkgs.nixlore.dev>
References: <309908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309908#issuecomment-2103413706
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wow, that vhost implementation really isn't all that good -- especially considering that the issue is literally part of our vm test:  https://github.com/NixOS/nixpkgs/blob/cc6431d5598071f0021efc6c009c79e5b5fe1617/nixos/tests/caddy.nix#L32-L35

Your fix lgtm, except that there are even more footguns.

For example, a valid vhost block may contain multiple hostnames/domains. Though I do acknoledge, that we have `services.caddy.virtualHosts.serverAliases` for that, technically.

E.g. 

```diff
diff --git a/nixos/tests/caddy.nix b/nixos/tests/caddy.nix
index 0efe8f94e39d..78ddbe3ba288 100644
--- a/nixos/tests/caddy.nix
+++ b/nixos/tests/caddy.nix
@@ -30,7 +30,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
       };
       specialisation.multiple-configs.configuration = {
         services.caddy.virtualHosts = {
-          "http://localhost:8080" = { };
+          "http://localhost:8080 http://localhost:9090" = { };
           "http://localhost:8081" = { };
         };
       };
```

fails with
```
caddy[1014]: {"level":"info","ts":1715286869.6120179,"msg":"using provided configuration","config_file":"/etc/caddy/caddy_config","config_adapter":"caddyfile"}
caddy[1014]: Error: adapting config using caddyfile: parsing caddyfile tokens for 'log': wrong argument count or unexpected line ending after 'http://localhost:9090.log', at /etc/caddy/caddy_config:15
systemd[1]: caddy.service: Control process exited, code=exited, status=1/FAILURE
systemd[1]: Reload failed for Caddy.
```

Because the filename isn't quoted.

Maybe something like

```
nix-repl> lib.replaceStrings [ "/" " " ] [ "_" "_" ] "http://localhost:8080 http://localhost:9090"
"http:__localhost:8080_http:__localhost:9090"
```

together with quotes?
