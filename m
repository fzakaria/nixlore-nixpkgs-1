From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Mon, 07 Jul 2025 15:34:01 +0000
Message-ID: <398587.rc2190419440@nixpkgs.nixlore.dev>
In-Reply-To: <398587.patch.87882c1e3eb9@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.patch.87882c1e3eb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2190419440
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall-firewalld.nix b/nixos/modules/services/networking/firewall-firewalld.nix
> @@ -0,0 +1,61 @@
> [...]
> +{
> +  config = lib.mkIf (cfg.enable && cfg.backend == "firewalld") {
> +    assertions = [
> +      {
> +        assertion = cfg.interfaces == { };
> +        message = ''
> +          Per interface configurations is not supported with the firewalld
> +          based firewall. Create zone files instead.

```suggestion
          based firewall. Create zone files with services.firewalld.zones instead.
```
