From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration.pl: Fix timers resulting in old unit running
Date: Mon, 29 Apr 2024 07:16:45 +0000
Message-ID: <307562.rc1582628566@nixpkgs.nixlore.dev>
In-Reply-To: <307562.patch.3f896ede16da@nixpkgs.nixlore.dev>
References: <307562@nixpkgs.nixlore.dev> <307562.patch.3f896ede16da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307562#discussion_r1582628566
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -933,16 +934,51 @@ sub filter_units {
> [...]
>  my @units_to_start_filtered = filter_units(\%units_to_start);
>  if (scalar(@units_to_start_filtered)) {
> -    print STDERR "starting the following units: ", join(", ", @units_to_start_filtered), "\n"
> +    # See note [systemd-timers-cancelling-stop-commands].
> +    print STDERR "starting (via restart, see #49415) the following units: ", join(", ", sort(@units_to_start_filtered)), "\n";
> +    system("$new_systemd/bin/systemctl", "restart", "--", sort(@units_to_start_filtered)) == 0 or $res = 4;
>  }
> +print STDERR "ensuring the following units and targets are started: ", join(", ", sort(keys(%units_to_start))), "\n";

Is this not potentially a quite long list. I thought this is what the filter above was for?
