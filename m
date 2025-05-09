From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iwd: move General.UseDefaultInterface to DriverQuirks.DefaultInterface
Date: Fri, 09 May 2025 04:33:01 +0000
Message-ID: <397001.rc2080914647@nixpkgs.nixlore.dev>
In-Reply-To: <397001.patch.8aa7a0765328@nixpkgs.nixlore.dev>
References: <397001@nixpkgs.nixlore.dev> <397001.patch.8aa7a0765328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397001#discussion_r2080914647
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
> @@ -61,6 +61,12 @@ in
>            Only one wireless daemon is allowed at the time: networking.wireless.enable and networking.wireless.iwd.enable are mutually exclusive.
>          '';
>        }
> +      {
> +        assertion = !(cfg.settings ? General && cfg.settings.General ? UseDefaultInterface);
> +        message = ''
> +          UseDefaultInterface has moved. Use settings.DriverQuirks.UseDefaultInterface instead.

This should specify the entire option names:
```
`networking.wireless.iwd.settings.General.UseDefaultInterface` has been deprecated. Use `networking.wireless.iwd.settings.DriverQuirks.UseDefaultInterface` instead.
```

(assertions display the raw message, unfortunately they don’t display context info)
