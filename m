From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewall: add defaultInterfaces option
Date: Sun, 28 Dec 2025 20:48:00 +0000
Message-ID: <288926.rc2649920229@nixpkgs.nixlore.dev>
In-Reply-To: <288926.rc2649363957@nixpkgs.nixlore.dev>
References: <288926@nixpkgs.nixlore.dev> <288926.rc2649363957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288926#discussion_r2649920229
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -278,13 +278,35 @@ in
> [...]
> +            defaultInterfaces = lib.genAttrs cfg.defaultInterfaces (
> +              interface:
> +              lib.mapAttrs (
> +                option: _: cfg.${option} ++ cfg.interfaces.${interface}.${option} or [ ]
> +              ) commonOptions
> +            );
> +          in
> +          defaultInterface // cfg.interfaces // defaultInterfaces;

- Knowing that the suggestion I wrote doesn't work, I totally rescind my comment. This is fine as-is
- We don't need to worry about the rank at all; This is an option marked `internal = true` and `visible = false`, and a grep thru nixpkgs shows it's only set here. This option should probably have `readOnly = true`.
- Separating the option and config (within the same file but a bunch of lines apart) is fine; that's just how nix modules are
- If you really wanted to keep them close together, you can add an inline module that only contains one option:

```nix
imports = [ {
  options.networking.firewall.allInterfaces = lib.mkOption { /* ... */ };
  config.networking.firewall.allInterfaces = lib.mkMerge [ /* ... */ ];
} ];
```
