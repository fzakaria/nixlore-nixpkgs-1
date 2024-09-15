From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `system.etc.overlay` doesn't create /etc/NIXOS file
Date: Sun, 15 Sep 2024 08:44:22 +0000
Message-ID: <341453.c2351468632@nixpkgs.nixlore.dev>
In-Reply-To: <341453@nixpkgs.nixlore.dev>
References: <341453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341453#issuecomment-2351468632
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found 22 references to `/etc/NIXOS` in nixpkgs which can be filtered down to steam, zsh, switch-to-configuration and various places that create it, not sure if any out of tree uses exit.

22 References of `/etc/NIXOS`
<pre>`
pkgs/shells/zsh/default.nix:if test -e /etc/NIXOS; then
pkgs/games/steam/fhsenv.nix:    if [ -f /etc/NIXOS ]; then   # Check only useful on NixOS
pkgs/games/steam/fhsenv.nix:    "--bind /etc/NIXOS /etc/NIXOS" # required 32bit driver check in runScript
configuration-ng/src/src/main.rs:    // This is a NixOS installation if it has /etc/NIXOS or a proper /etc/os-release.
pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs:    if !Path::new("/etc/NIXOS").is_file()
nixos/tests/switch-test.nix:    # when /etc/NIXOS is missing. If the parser does not work, switch-to-configuration
nixos/tests/switch-test.nix:    machine.succeed("rm /etc/NIXOS")
nixos/modules/system/boot/stage-1-init.sh:    touch "$root/etc/NIXOS"
nixos/modules/system/etc/setup-etc.pl:# Create /etc/NIXOS tag if not exists.
nixos/modules/system/etc/setup-etc.pl:open TAG, ">>/etc/NIXOS";
nixos/modules/system/activation/switch-to-configuration.pl:# This is a NixOS installation if it has /etc/NIXOS or a proper
nixos/modules/system/activation/switch-to-configuration.pl:if (!-f "/etc/NIXOS" && (read_file("/etc/os-release", err_mode => "quiet") // "") !~ /^ID="?@distroId@"?/msx) {
nixos/modules/installer/cd-dvd/iso-image.nix:        # /etc/NIXOS tag.
nixos/modules/installer/cd-dvd/iso-image.nix:        touch /etc/NIXOS
nixos/modules/installer/netboot/netboot.nix:        # /etc/NIXOS tag.
nixos/modules/installer/netboot/netboot.nix:        touch /etc/NIXOS
nixos/modules/installer/sd-card/sd-image.nix:        # nixos-rebuild also requires a "system" profile and an /etc/NIXOS tag.
nixos/modules/installer/sd-card/sd-image.nix:        touch /etc/NIXOS
nixos/doc/manual/installation/installing-from-other-distro.section.md:1.  Set up the `/etc/NIXOS` and `/etc/NIXOS_LUSTRATE` files:
nixos/doc/manual/installation/installing-from-other-distro.section.md:    `/etc/NIXOS` officializes that this is now a NixOS partition (the
nixos/doc/manual/installation/installing-from-other-distro.section.md:    $ sudo touch /etc/NIXOS
nixos/doc/manual/installation/installing-from-other-distro.section.md:    $ echo etc/nixos | sudo tee -a /etc/NIXOS_LUSTRATE
`</pre>
