From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stirling-pdf: init module
Date: Sun, 21 Apr 2024 13:13:26 +0000
Message-ID: <305307.rc1573749056@nixpkgs.nixlore.dev>
In-Reply-To: <305307.patch.c372b264eadd@nixpkgs.nixlore.dev>
References: <305307@nixpkgs.nixlore.dev> <305307.patch.c372b264eadd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305307#discussion_r1573749056
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stirling-pdf.nix b/nixos/modules/services/web-apps/stirling-pdf.nix
> @@ -0,0 +1,168 @@
> [...]
> +      default = null;
> +      description = ''
> +        File containing additional environment variables to pass to Stirling PDF.
> +      '';
> +    };
> +
> +    nginx = mkOption {
> +      type = nullOr (submodule (import ../web-servers/nginx/vhost-options.nix { inherit config lib; }));

```suggestion
      type = nullOr options.services.nginx.virtualHosts.type.nestedTypes.elemType;
```

it might be better here to reference the vhost option's type via the module system (add `options` to the module's arguments), so as to not depend on relative file paths as an API (which would break if e.g. the project ever decides to do something like the pkgs/by-name migration with modules, or if the nginx module's files are otherwise restructured)

Edit: missed that of course `services.nginx.virtualHosts` is an attrset of submodules, and you only want a single submodule here; have updated the suggestion
