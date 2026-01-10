From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.resolved: Move to systemd tooling
Date: Sat, 10 Jan 2026 23:15:09 +0000
Message-ID: <416720.rc2679059033@nixpkgs.nixlore.dev>
In-Reply-To: <416720.patch.ab385083dca8@nixpkgs.nixlore.dev>
References: <416720@nixpkgs.nixlore.dev> <416720.patch.ab385083dca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416720#discussion_r2679059033
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -2,160 +2,76 @@
> [...]
> +    (mkRenamedOptionModule
> +      [ "services" "resolved" "dnssec" ]
> +      [ "services" "resolved" "settings" "Resolve" "DNSSEC" ]
> +    )
> +    (mkRenamedOptionModule
> +      [ "services" "resolved" "dnsovertls" ]
> +      [ "services" "resolved" "settings" "Resolve" "DNSOverTLS" ]
> +    )

```suggestion
    )
    (mkRemovedOptionModule
      [ "services" "resolved" "extraConfig" ]
      "Use services.resolved.settings instead"
    )
```
