From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Tue, 26 Dec 2023 01:55:30 +0000
Message-ID: <270727.rc1436190803@nixpkgs.nixlore.dev>
In-Reply-To: <270727.rc1409819183@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev> <270727.rc1409819183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1436190803
X-GitHub-Login: nikstur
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

I significantly reworked the previous PR: https://github.com/NixOS/nixpkgs/pull/271067
