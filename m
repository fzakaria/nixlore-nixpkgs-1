From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration.pl: Fix timers resulting in old unit running
Date: Tue, 30 Apr 2024 17:23:58 +0000
Message-ID: <307562.rc1585236248@nixpkgs.nixlore.dev>
In-Reply-To: <307562.patch.3f896ede16da@nixpkgs.nixlore.dev>
References: <307562@nixpkgs.nixlore.dev> <307562.patch.3f896ede16da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307562#discussion_r1585236248
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -806,6 +806,7 @@ sub filter_units {
>          print STDERR "stopping the following units: ", join(", ", @units_to_stop_filtered), "\n";
>      }
>      # Use current version of systemctl binary before daemon is reexeced.
> +    # The stop may be cancelled by a timer, see note [systemd-timers-cancelling-stop-commands].

~~But this stopping units that are getting removed from the NixOS configuration right? So this specific case here is probably very rare (I hope)~~
