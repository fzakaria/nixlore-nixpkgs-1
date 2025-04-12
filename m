From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gowitness: init module
Date: Sat, 12 Apr 2025 21:18:03 +0000
Message-ID: <398196.rc2040742283@nixpkgs.nixlore.dev>
In-Reply-To: <398196.patch.10b6062e4609@nixpkgs.nixlore.dev>
References: <398196@nixpkgs.nixlore.dev> <398196.patch.10b6062e4609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398196#discussion_r2040742283
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/gowitness.nix b/nixos/modules/services/security/gowitness.nix
> @@ -0,0 +1,142 @@
> [...]
> +      description = ''
> +        The gowitness service group.
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.packages = [ cfg.package ];

```suggestion
```
`systemd.packages` is to use systemd units from the packages, and Gowitness doesn't provide any. Since you're writing the units yourself, you don't need that
