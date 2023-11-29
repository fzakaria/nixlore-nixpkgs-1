From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Wed, 29 Nov 2023 20:34:46 +0000
Message-ID: <270727.rc1409835577@nixpkgs.nixlore.dev>
In-Reply-To: <270727.rc1409819183@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev> <270727.rc1409819183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1409835577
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

Yes this already catastrophically exploded in our faces: https://github.com/NixOS/nixpkgs/pull/269983
I thought that because tmpfiles is ordered before sysinit.target this would all work out correctly. 
However this is not the case.

Overall, stc orders units correctly but not necessarily across target boundaries. And apparently sysinit.target is a boundary we cannot overcome right now.

 I think I'll just add an (re-)activationScript that runs systemd-sysusers before systemd-tmpfiles
