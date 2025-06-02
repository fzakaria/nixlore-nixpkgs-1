From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {nixos/,}cockpit: add branding + small fixes
Date: Mon, 02 Jun 2025 14:45:40 +0000
Message-ID: <413033.rc2121380949@nixpkgs.nixlore.dev>
In-Reply-To: <413033.rc2121326403@nixpkgs.nixlore.dev>
References: <413033@nixpkgs.nixlore.dev> <413033.rc2121326403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413033#discussion_r2121380949
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/cockpit.nix b/nixos/modules/services/monitoring/cockpit.nix
> @@ -62,16 +69,28 @@ in
> [...]
> -    # generate cockpit settings
> -    environment.etc."cockpit/cockpit.conf".source = settingsFormat.generate "cockpit.conf" cfg.settings;
> +    environment.etc = {
> +      # generate cockpit settings
> +      "cockpit/cockpit.conf".source = settingsFormat.generate "cockpit.conf" cfg.settings;
> +
> +      # Add "Web console: ..." line to issue and MOTD
> +      "issue.d/cockpit.issue" = {

Issue is mostly for agetty: printed **before** login on TTYs. In `agetty(8)` it lists `/etc/issue.d` as one of the places it looks for to print issue files (but they must have `.issue` extension)

MOTD (message of the day) is for other programs, e.g. those that use PAM for authentication, there is the option `security.pam.services.<name>.showMotd` to enable it. Then it will be shown **after** logging in -- for example if you enable it for the sshd PAM service, it'll show the Cockpit banner when you SSH into the machine. There is a man page `pam_motd(8)` that describes it in more detail.

AFAIK default NixOS behavior is to enable issue and disable MOTD. If MOTD is enabled, the banner will show there by default (unless disabled with `showBanner = false`).
