From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] earlyoom: use upstream systemd service and add proper test
Date: Sat, 04 Jan 2025 13:42:18 +0000
Message-ID: <331580.rc1903101812@nixpkgs.nixlore.dev>
In-Reply-To: <331580.patch.acc2ec20ed3c@nixpkgs.nixlore.dev>
References: <331580@nixpkgs.nixlore.dev> <331580.patch.acc2ec20ed3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331580#discussion_r1903101812
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
> @@ -127,8 +136,11 @@ in
> [...]
>      extraArgs = mkOption {
>        type = types.listOf types.str;
> -      default = [];
> -      example = [ "-g" "--prefer '(^|/)(java|chromium)$'" ];
> +      default = [ ];
> +      example = [
> +        "-g"
> +        "--prefer '(^|/)(java|chromium)$'"

This format seems to no longer work due to the call to `lib.escapeShellArgs` that wasn't previously there. I had to split out space-separated flags into individual list items: https://github.com/msfjarvis/dotfiles/commit/a711550e4e38256a2834a40a893fddbab206c359

Without the change in my configuration, the flag that ended up in `EARLYOOM_ARGS` was `'--avoid '\\''^(gnome.*|firefox.*|pipewire.*|git.*)$'\\'''` which was seen by earlyoom as a single parameter not a flag and caused the service to stop running.
