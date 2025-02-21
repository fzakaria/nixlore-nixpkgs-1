From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/systemd-resolved: add mDNS support option, open firewall
Date: Fri, 21 Feb 2025 15:57:06 +0000
Message-ID: <383973.rc1965737184@nixpkgs.nixlore.dev>
In-Reply-To: <383973.patch.131cf6579d08@nixpkgs.nixlore.dev>
References: <383973@nixpkgs.nixlore.dev> <383973.patch.131cf6579d08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383973#discussion_r1965737184
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -71,22 +121,19 @@ in
> [...]
> +      description = ''
> +        Controls Multicast DNS (mDNS) support
> +        (RFC 6762[2]) on the local host.
> +      '';
> +    };
> +
>      services.resolved.llmnr = mkOption {
> -      default = "true";

You removed `default`, and per [the manual]:
> if a default is not given, then users of the module will have to define the value of the option, otherwise an error will be thrown.

In this case, “users of the module” are all NixOS users, since the module is imported unconditionally.

[the manual]: https://nixos.org/manual/nixos/unstable/#sec-option-declarations
