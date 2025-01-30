From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/recyclarr: init module
Date: Thu, 30 Jan 2025 22:34:18 +0000
Message-ID: <374070.rc1936381601@nixpkgs.nixlore.dev>
In-Reply-To: <374070.patch.77163c220560@nixpkgs.nixlore.dev>
References: <374070@nixpkgs.nixlore.dev> <374070.patch.77163c220560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374070#discussion_r1936381601
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/recyclarr.nix b/nixos/modules/services/misc/recyclarr.nix
> @@ -0,0 +1,166 @@
> [...]
> +            instance_name = "main";
> +            base_url = "http://localhost:7878";
> +            api_key = {
> +              _secret = "/run/credentials/recyclarr.service/radarr-api_key";
> +            };
> +          }];
> +        }
> +      '';

Doesn't have any comments/functions/other non-serializable content and therefore can simply be a boring expression (unformatted in the suggestion):

```suggestion
      example =
        {
          sonarr = [{
            instance_name = "main";
            base_url = "http://localhost:8989";
            api_key = {
              _secret = "/run/credentials/recyclarr.service/sonarr-api_key";
            };
          }];
          radarr = [{
            instance_name = "main";
            base_url = "http://localhost:7878";
            api_key = {
              _secret = "/run/credentials/recyclarr.service/radarr-api_key";
            };
          }];
        }
      ;
```
