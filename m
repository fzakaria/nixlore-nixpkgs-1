From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwm-status: use structured RFC42 style settings
Date: Sat, 14 Jun 2025 05:09:17 +0000
Message-ID: <416212.rc2146444002@nixpkgs.nixlore.dev>
In-Reply-To: <416212.patch.07abe18272c3@nixpkgs.nixlore.dev>
References: <416212@nixpkgs.nixlore.dev> <416212.patch.07abe18272c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416212#discussion_r2146444002
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -44,6 +44,8 @@
>  
>  - The `services.siproxd` module has been removed as `siproxd` is unmaintained and broken with libosip 5.x.
>  
> +- The `dwm-status` module now uses `settings` instead of plain-text `extraConfig` and generates the config file completely from Nix attrs (ensuring [RFC0042](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) compliancy).

What about this wording instead? Personally I'd also omit the "which is RFC0042 compliant" part as I don't think the end user needs to know about it. For removing the technical details like "plain-text" and "Nix attrs", I think the user should look at the options documentation for reference on how to migrate, an example for it would be nice (see next comment)
```suggestion
- `services.dwm-status.extraConfig` was removed. It has been replaced by [](#opt-services.dwm-status.settings) which is [RFC0042](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) compliant.
```
