From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Wed, 29 Nov 2023 20:16:51 +0000
Message-ID: <270727.rc1409819183@nixpkgs.nixlore.dev>
In-Reply-To: <270727@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1409819183
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -889,10 +889,6 @@ sub filter_units {
>  
>  close($list_active_users) || die("Unable to close the file handle to loginctl");
>  
> -# Set the new tmpfiles
> -print STDERR "setting up tmpfiles\n";
> -system("$new_systemd/bin/systemd-tmpfiles", "--create", "--remove", "--exclude-prefix=/dev") == 0 or $res = 3;
> -

So this implicitly always ran before any units told to "refresh" themselves, or start for the first time.
Many services use `systemd.tmpfiles.rules` to create a directory that the service needs, so this must run before any services are started, (or - I suppose - restarted or reloaded).
How can a service ensure that `systemd-tmpfiles` runs before it starts?
I don't think we have any mechanism for applying an ordering to the "switch" operations on units.
Until we have something for that, perhaps the new unit should always be (re)started before all other units?
