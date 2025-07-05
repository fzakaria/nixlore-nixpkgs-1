From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloud-ddns: init package and module
Date: Sat, 05 Jul 2025 18:24:53 +0000
Message-ID: <422757.rc2187548951@nixpkgs.nixlore.dev>
In-Reply-To: <422757.patch.037701508613@nixpkgs.nixlore.dev>
References: <422757@nixpkgs.nixlore.dev> <422757.patch.037701508613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422757#discussion_r2187548951
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloud-ddns.nix b/nixos/modules/services/networking/cloud-ddns.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +    package = lib.mkOption {
> +      type = lib.types.package;
> +      default = pkgs.cloud-ddns;
> +      description = ''
> +        This is a Go application that acts as a Dynamic DNS (DDNS) bridge,
> +        converting DynDNS-formatted HTTP requests into API calls for cloud DNS services.
> +      '';

```suggestion
  options.services.cloud-ddns = {
    enable = lib.mkEnableOption "cloud-ddns, a simple DDNS server for Cloud API DNS updates";

    package = lib.mkPackageOption pkgs "cloud-ddns" { };
```
imho it's better to put the description into `.enable`
