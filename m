From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-docs: init
Date: Tue, 29 Apr 2025 23:28:28 +0000
Message-ID: <401798.rc2067577402@nixpkgs.nixlore.dev>
In-Reply-To: <401798.patch.f3120f071074@nixpkgs.nixlore.dev>
References: <401798@nixpkgs.nixlore.dev> <401798.patch.f3120f071074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401798#discussion_r2067577402
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
> @@ -0,0 +1,576 @@
> [...]
> +              readOnly = true;
> +              description = "Port used by collaboration server to listen to";
> +            };
> +
> +            COLLABORATION_BACKEND_BASE_URL = mkOption {
> +              type = types.str;
> +              default = "https://${cfg.domain}";
> +              defaultText = "https://\${cfg.domain}";

```suggestion
              defaultText = lib.literalExpression "https://\${cfg.domain}";
```
