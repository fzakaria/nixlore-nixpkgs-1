From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autobrr: init at 1.57.0
Date: Wed, 14 Feb 2024 04:03:32 +0000
Message-ID: <287593.rc1488857665@nixpkgs.nixlore.dev>
In-Reply-To: <287593.patch.468bfcc48610@nixpkgs.nixlore.dev>
References: <287593@nixpkgs.nixlore.dev> <287593.patch.468bfcc48610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287593#discussion_r1488857665
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autobrr.nix b/nixos/modules/services/misc/autobrr.nix
> @@ -0,0 +1,70 @@
> [...]
> +  options = {
> +    services.autobrr = {
> +      enable = mkEnableOption (lib.mdDoc "Autobrr");
> +
> +      openFirewall = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = lib.mdDoc "Open ports in the firewall for the Autobrr web interface.";

```suggestion
        description = "Open ports in the firewall for the Autobrr web interface.";
```
`lib.mdDoc` is now just an alias and can be safely removed everywhere.
see https://github.com/NixOS/nixpkgs/commit/d36f950d405369abca5144b14a201bc25c4a080a and https://github.com/NixOS/nixpkgs/pull/237557
