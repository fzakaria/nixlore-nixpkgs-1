From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pr-tracker: init module
Date: Thu, 10 Oct 2024 17:02:13 +0000
Message-ID: <334482.rc1795812868@nixpkgs.nixlore.dev>
In-Reply-To: <334482.patch.455b9ab10e42@nixpkgs.nixlore.dev>
References: <334482@nixpkgs.nixlore.dev> <334482.patch.455b9ab10e42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334482#discussion_r1795812868
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pr-tracker.nix b/nixos/modules/services/web-apps/pr-tracker.nix
> @@ -0,0 +1,315 @@
> [...]
> +      type = types.port;
> +      default = 3000;
> +      description = ''
> +        TCP port where pr-tracker socket listens.
> +      '';
> +    };
> +
> +    openFirewall = mkOption {

I don't think you would want to expose this service as is to the web. Since the nginx config is a bit none standard I would suggest to put it into this module.

I use the following

```
        "tracker.example.de" = {
          forceSSL = true;
          enableACME = true;
          locations."/" = {
            proxyPass = "http://unix:/run/pr-tracker/pr-tracker.sock:/pr-tracker.html";
            extraConfig = ''
              proxy_http_version 1.1;
            '';
          };
        };
```
