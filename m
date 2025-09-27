From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hddfancontrol: loosen pwmPaths and disks types to str, nixos/hddtemp: allow command substitution for drives
Date: Sat, 27 Sep 2025 17:33:56 +0000
Message-ID: <421862.rc2384256753@nixpkgs.nixlore.dev>
In-Reply-To: <421862.patch.a135e7366e89@nixpkgs.nixlore.dev>
References: <421862@nixpkgs.nixlore.dev> <421862.patch.a135e7366e89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421862#discussion_r2384256753
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/hddfancontrol.nix b/nixos/modules/services/hardware/hddfancontrol.nix
> @@ -52,21 +52,30 @@ in
> [...]
>                    description = ''
>                      PWM filepath(s) to control fan speed (under /sys), followed by initial and fan-stop PWM values
> +                    Can also use command substitution to ensure the correct hwmonX is selected on every boot
>                    '';
> -                  example = [ "/sys/class/hwmon/hwmon2/pwm1:30:10" ];
> +                  example = [
> +                    "/sys/class/hwmon/hwmon2/pwm1:30:10"
> +                    "`echo /sys/devices/platform/nct6775.656/hwmon/hwmon[[:print:]]`/pwm4:80:20"

Can `[[:print:]]` actually be used in shell globs like this?  I'm a bit lost figuring out how this works.
