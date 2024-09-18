From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/piped: init module
Date: Wed, 18 Sep 2024 07:47:08 +0000
Message-ID: <317817.rc1764564544@nixpkgs.nixlore.dev>
In-Reply-To: <317817.patch.9ec3a1b572c9@nixpkgs.nixlore.dev>
References: <317817@nixpkgs.nixlore.dev> <317817.patch.9ec3a1b572c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317817#discussion_r1764564544
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/piped.nix b/nixos/modules/services/web-apps/piped.nix
> @@ -0,0 +1,386 @@
> [...]
> +      services.nginx = {
> +        enable = true;
> +        virtualHosts.${cfg.frontend.domain} = {
> +          locations."/" = {
> +            root = pkgs.runCommand "piped-frontend-patched" {} ''
> +              cp -r ${cfg.frontend.package} $out
> +              chmod -R +w $out
> +              ${pkgs.gnused}/bin/sed -i 's|https://pipedapi.kavin.rocks|${cfg.backend.externalUrl}|g' $out/{opensearch.xml,assets/*}

```suggestion
              ${lib.getExe pkgs.gnused} -i 's|https://pipedapi.kavin.rocks|${cfg.backend.externalUrl}|g' $out/{opensearch.xml,assets/*}
```
or adding `gnused` to `nativeBuildInputs`
