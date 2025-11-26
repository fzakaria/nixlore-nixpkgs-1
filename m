From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/headplane: init module, 0.6.1
Date: Wed, 26 Nov 2025 20:12:40 +0000
Message-ID: <398667.rc2566374599@nixpkgs.nixlore.dev>
In-Reply-To: <398667.patch.aee6662b429c@nixpkgs.nixlore.dev>
References: <398667@nixpkgs.nixlore.dev> <398667.patch.aee6662b429c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398667#discussion_r2566374599
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headplane.nix b/nixos/modules/services/networking/headplane.nix
> @@ -0,0 +1,439 @@
> [...]
> +          };
> +
> +          headscale = mkOption {
> +            type = types.submodule {
> +              options = {
> +                url = mkOption {
> +                  type = types.str;
> +                  default = "http://127.0.0.1:8080";

If you run headplane, you probably also run headscale on the same machine, or at least make this conditional so that when headplane is enabled, set this as the default.

```suggestion
                  default = "http://127.0.0.1:${toString config.services.headscale.port}";
                  defaultText = lib.literalExpression ''http://127.0.0.1:''${toString config.services.headscale.port}'';
```
