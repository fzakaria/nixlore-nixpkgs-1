From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Wed, 29 Nov 2023 20:07:03 +0000
Message-ID: <270727.rc1409810066@nixpkgs.nixlore.dev>
In-Reply-To: <270727.rc1408519316@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev> <270727.rc1408519316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1409810066
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
> @@ -72,6 +87,30 @@ in
> [...]
> +          Note: This is currently experimental. Only enable this option if you're
> +          confident that you can recover your system if it breaks.
> +        '';
> +      };
> +
> +      mutable = mkOption {
> +        type = types.bool;
> +        default = true;

Yes exactly, you would either create an empty /etc/machine-id via environment.etc and let systemd mount a tmpfs over it or you hard code it in your config (which might not be a bad idea). 

The immutable /etc is the one with the most unexpected things to happen. However since this is opt-in I think its fine for now.
