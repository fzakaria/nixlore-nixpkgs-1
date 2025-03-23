From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/alist: init
Date: Sun, 23 Mar 2025 20:52:27 +0000
Message-ID: <355716.rc2009248456@nixpkgs.nixlore.dev>
In-Reply-To: <355716.patch.662685a42111@nixpkgs.nixlore.dev>
References: <355716@nixpkgs.nixlore.dev> <355716.patch.662685a42111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355716#discussion_r2009248456
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alist.nix b/nixos/modules/services/web-apps/alist.nix
> @@ -0,0 +1,302 @@
> [...]
> +        ${utils.genJqSecretsReplacementSnippet cfg.settings "/run/alist/new"}
> +
> +        ${lib.optionalString cfg.mutableConfig ''
> +          [ -e "${cfg.stateDir}/config.json" ] && cp "${cfg.stateDir}/config.json" /run/alist/old && \
> +          ${lib.getExe pkgs.jq} -s '.[0] * .[1]' /run/alist/old /run/alist/new > /run/alist/result && \
> +          mv /run/alist/result /run/alist/new && \
> +          rm -f /run/alist/old
> +        ''}

```suggestion
      '' + lib.optionalString cfg.mutableConfig ''
          if [ -e "${cfg.stateDir}/config.json" ]; then
            cp "${cfg.stateDir}/config.json" /run/alist/old
            ${lib.getExe pkgs.jq} -s '.[0] * .[1]' /run/alist/old /run/alist/new > /run/alist/result
            mv /run/alist/result /run/alist/new
          fi
          rm -f /run/alist/old
      '' + ''
```
