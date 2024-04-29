From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration.pl: Fix timers resulting in old unit running
Date: Mon, 29 Apr 2024 15:50:50 +0000
Message-ID: <307562.rc1583320871@nixpkgs.nixlore.dev>
In-Reply-To: <307562.rc1582628566@nixpkgs.nixlore.dev>
References: <307562@nixpkgs.nixlore.dev> <307562.rc1582628566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307562#discussion_r1583320871
X-GitHub-Login: nh2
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

It's a medium long list on my servers, e.g. 3-4 lines in my 100-char terminal.

I believe it is worth showing, because:

* It's useful for debugging what's going on. The `systemctl start` done here is one of the 3 key actions done in configuration switching (the other ones being `stop` and `restart`), and depending on what your units/targets do, it may be the last line you see before your server loses the network or desktop loses the GPU output. In those cases, it can be extremely helpful to see what's being started.
* This not being an invisble `start` invocation will hopefully reduce the number of issues people can't diagnose/solve by themselves, and thus number of issues they file. Most NixOS users understand `systemctl` and can reproduce issues when being told what `systemctl` commands to run, but much fewer users are able/willing to read/modify Perl to be able see the invocation.

I added it as a separate log line in addition to the previous one that lists only the stopped units, so that the short, most important line stays easy to read for the user. Then the longer line follows, which the user can ignore if their system didn't go down.
