From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: fix systemd-boot security warnings
Date: Mon, 08 Apr 2024 18:51:11 +0000
Message-ID: <300673.rc1556316830@nixpkgs.nixlore.dev>
In-Reply-To: <300673.rc1556261947@nixpkgs.nixlore.dev>
References: <300673@nixpkgs.nixlore.dev> <300673.rc1556261947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300673#discussion_r1556316830
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -453,6 +453,17 @@ sub in {
> [...]
>      }
>  
> +    # Preserve umask (fmask, dmask) settings for vfat filesystems.
> +    # (The default is to mount these world-readable, but that's a security risk
> +    # for the EFI System Partition.)
> +    if ($fsType eq "vfat") {
> +        for (@superOptions) {
> +            if ($_ =~ /fmask|dmask/) {

Yes, it seems so. (I started looking for `umask`, then noticed that `/proc/self/mountinfo` represents `umask` as  `fmask` + `dmask`.)
