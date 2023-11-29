From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Wed, 29 Nov 2023 20:22:59 +0000
Message-ID: <270727.rc1409824831@nixpkgs.nixlore.dev>
In-Reply-To: <270727.rc1409819183@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev> <270727.rc1409819183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1409824831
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

(off-topic, because we can't change all services overnight:)
I do think services should just add an `ExecStart` that runs as root and takes care of directory setup, if they can't use the systemd `StateDirectory` etc. It's more self-contained and robust that way.

Unfortunately `ExecStart` is unpleasant to work with. I think we should either
- have https://github.com/NixOS/nixpkgs/pull/154154
- or remove `systemd.services.<name>.script`.
