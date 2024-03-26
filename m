From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Initial Prometheus DNSSEC Exporter package, module and test
Date: Tue, 26 Mar 2024 15:57:27 +0000
Message-ID: <299230.rc1539550315@nixpkgs.nixlore.dev>
In-Reply-To: <299230.patch.d6ea20b53ea0@nixpkgs.nixlore.dev>
References: <299230@nixpkgs.nixlore.dev> <299230.patch.d6ea20b53ea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299230#discussion_r1539550315
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/dnssec.nix b/nixos/modules/services/monitoring/prometheus/exporters/dnssec.nix
> @@ -0,0 +1,98 @@
> [...]
> +in
> +{
> +  port = 9204;
> +  extraOpts = {
> +    configuration = mkOption {
> +      type = types.nullOr types.attrs;
> +      default = null;
> +      description = lib.mdDoc ''

```suggestion
      description = ''
```
`mdDoc` is currently a no-op, same applies for the other usages.
