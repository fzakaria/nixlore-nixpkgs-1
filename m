From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: add nix.settings.extra-system-features
Date: Tue, 18 Feb 2025 04:09:27 +0000
Message-ID: <382766.rc1959030975@nixpkgs.nixlore.dev>
In-Reply-To: <382766.patch.bd8f8d4ee325@nixpkgs.nixlore.dev>
References: <382766@nixpkgs.nixlore.dev> <382766.patch.bd8f8d4ee325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382766#discussion_r1959030975
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
> @@ -333,7 +333,15 @@ in
> [...]
>                  The set of features supported by the machine. Derivations
>                  can express dependencies on system features through the
> -                `requiredSystemFeatures` attribute.
> +                `requiredSystemFeatures` attribute. Also see {option}`nix.settings.extra-system-features`.
> +              '';
> +            };
> +
> +            extra-system-features = mkOption {

Given that `settings.system-features` already will do merge across the whole of the nixos module system, why do we need to document this option?
