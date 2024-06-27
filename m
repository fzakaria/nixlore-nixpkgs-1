From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fedimintd: init services
Date: Thu, 27 Jun 2024 11:09:58 +0000
Message-ID: <322815.rc1656945922@nixpkgs.nixlore.dev>
In-Reply-To: <322815.patch.ba727987d4a8@nixpkgs.nixlore.dev>
References: <322815@nixpkgs.nixlore.dev> <322815.patch.ba727987d4a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322815#discussion_r1656945922
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fedimintd.nix b/nixos/modules/services/networking/fedimintd.nix
> @@ -0,0 +1,357 @@
> [...]
> +
> +          {
> +            enableACME = mkDefault true;
> +            forceSSL = mkDefault true;
> +            locations."/ws/" = {
> +              proxyPass = "http://127.0.0.1:${builtins.toString cfg.api.port}/";
> +              proxyWebsockets = true;
> +              extraConfig = "proxy_pass_header Authorization;";

```suggestion
              extraConfig = ''
                proxy_pass_header Authorization;
              '';
```
otherwise it might get concatinated wrongly when being merged
