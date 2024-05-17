From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] artalk: init at 2.8.6
Date: Fri, 17 May 2024 18:11:46 +0000
Message-ID: <308423.rc1605393266@nixpkgs.nixlore.dev>
In-Reply-To: <308423.patch.da28a5ff2a83@nixpkgs.nixlore.dev>
References: <308423@nixpkgs.nixlore.dev> <308423.patch.da28a5ff2a83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308423#discussion_r1605393266
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/artalk.nix b/nixos/modules/services/web-apps/artalk.nix
> @@ -0,0 +1,131 @@
> [...]
> +              cat "${cfg.configFile}" | ${pkgs.yj}/bin/yj > "/run/artalk/old"
> +              ${pkgs.jq}/bin/jq -s '.[0] * .[1]' "/run/artalk/old" "/run/artalk/new" > "/run/artalk/result"
> +              cat "/run/artalk/result" | ${pkgs.yj}/bin/yj -r > "${cfg.configFile}"
> +              rm /run/artalk/{old,new,result}
> +            ''
> +          else
> +            ''
> +              cat /run/artalk/new | ${pkgs.yj}/bin/yj -r > "${cfg.configFile}"

```suggestion
              cat /run/artalk/new | ${lib.getExe pkgs.yj} -r > "${cfg.configFile}"
```
