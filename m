From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mullvad-vpn: build from source, inherit mullvad version
Date: Fri, 24 Jul 2026 10:01:53 +0000
Message-ID: <414831.rc3644539187@nixpkgs.nixlore.dev>
In-Reply-To: <414831.patch.04de5c10bb35@nixpkgs.nixlore.dev>
References: <414831@nixpkgs.nixlore.dev> <414831.patch.04de5c10bb35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414831#discussion_r3644539187
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mullvad-vpn.nix b/nixos/modules/services/networking/mullvad-vpn.nix
> @@ -5,103 +5,114 @@
> [...]
> +        }', but this package has indicated that it does not contain a Mullvad VPN Daemon. This may be due to the fact that you have configured 'services.mullvad-vpn.package' to point to 'pkgs.mullvad-vpn', which no longer contains the Mullvad Daemon. Please unset 'services.mullvad-vpn.package' and enable 'services.mullvad-vpn.gui.enable' if you wish to use Mullvad VPN's graphical user interface.";
> +      }
> +    ];
> +
> +    warnings =
> +      optional (!(cfg.gui.package.hasMullvadGUI or false))
> +        "'services.mullvad-vpn.gui.package' reports that it does not contain a Mullvad VPN graphical user interface. The Mullvad VPN desktop app may be unavailable.";
> +

Reviewers: This is a guardrail to prevent users migrating to 26.11 from accidentally breaking their Mullvad configurations if they have the main package set to `mullvad-vpn`, as it no longer contains the daemon. It works by checking some `passthru` values present in each of the Mullvad packages. `hasMullvadDaemon` is being added in #545163.
