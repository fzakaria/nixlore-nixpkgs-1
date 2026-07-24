From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mullvad-vpn: build from source, inherit mullvad version
Date: Fri, 24 Jul 2026 10:05:03 +0000
Message-ID: <414831.rc3644554978@nixpkgs.nixlore.dev>
In-Reply-To: <414831.patch.04de5c10bb35@nixpkgs.nixlore.dev>
References: <414831@nixpkgs.nixlore.dev> <414831.patch.04de5c10bb35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414831#discussion_r3644554978
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mullvad-vpn.nix b/nixos/modules/services/networking/mullvad-vpn.nix
> @@ -5,103 +5,114 @@
> [...]
> -    package = mkPackageOption pkgs "mullvad" {
> -      example = "pkgs.mullvad-vpn";
> -      extraDescription = ''
> -        `pkgs.mullvad` only provides the CLI tool, `pkgs.mullvad-vpn` provides both the CLI and the GUI.
> -      '';
> +    gui = {
> +      enable = mkEnableOption "the Mullvad VPN graphical user interface";
> +      package = mkPackageOption pkgs "mullvad-vpn" { };

Reviewers: Swapped the order of the `package` option in the module file, and updated some descriptions so they fit better with `mkEnableOption`. We no longer use custom `mkOption`s.
