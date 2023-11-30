From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/switch-to-configuration: add sysinit-reactivation.target
Date: Thu, 30 Nov 2023 09:33:33 +0000
Message-ID: <271067.rc1410399099@nixpkgs.nixlore.dev>
In-Reply-To: <271067.rc1410374739@nixpkgs.nixlore.dev>
References: <271067@nixpkgs.nixlore.dev> <271067.rc1410374739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271067#discussion_r1410399099
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -889,9 +889,16 @@ sub filter_units {
> [...]
> +# cannot use X-StopOnReconfiguration to restart sysinit.target because then ALL
> +# services of the system would be restarted since all normal services have a
> +# default dependency on sysinit.target. This target ensures that services
> +# ordered before sysinit.target get started in the correct order, most notably
> +# BEFORE the rest of the services. Ordering between these services is
> +# respected.
> +print STDERR "restarting sysinit-reactivation.target\n";
> +system("$new_systemd/bin/systemctl", "restart", "sysinit-reactivation.target") == 0 or $res = 4;

No the big argument is that we can now respect the ordering between the services pulled in by sysinit. Concretely, this allows us to restart sysusers BEFORE tmpfiles which wasn't previously possible.
