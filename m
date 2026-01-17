From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.resolved: Move to systemd tooling
Date: Sat, 17 Jan 2026 00:45:59 +0000
Message-ID: <416720.rc2700454582@nixpkgs.nixlore.dev>
In-Reply-To: <416720.rc2700435835@nixpkgs.nixlore.dev>
References: <416720@nixpkgs.nixlore.dev> <416720.rc2700435835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416720#discussion_r2700454582
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -179,16 +101,23 @@ in
> [...]
> +      # If updating any of these attrs, also update the defaultText above.
> +      services.resolved.settings.Resolve = {
> +        DNS = config.networking.nameservers;
> +        DNSOverTLS = mkOptionDefault false;
> +        DNSSEC = mkOptionDefault false;
> +        Domains = mkOptionDefault config.networking.search;
> +        LLMNR = mkOptionDefault true;
> +      };

~~No, it's good that they're RFC-42-ified. We just need to fix the issue where initrd relies on non-existent definitions when the host doesn't have resolved enabled.~~

Think he meant doing the `freeformType` style stuff; I misunderstood
