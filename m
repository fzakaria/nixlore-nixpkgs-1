From: "ipetkov" <ipetkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ups: fix shutting down the UPS from primary monitors
Date: Tue, 12 Dec 2023 23:40:41 +0000
Message-ID: <273397.rc1424687010@nixpkgs.nixlore.dev>
In-Reply-To: <273397.rc1423234696@nixpkgs.nixlore.dev>
References: <273397@nixpkgs.nixlore.dev> <273397.rc1423234696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273397#discussion_r1424687010
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/ups.nix b/nixos/modules/services/monitoring/ups.nix
> @@ -590,6 +590,7 @@ in
>        "d /var/lib/nut 700"
>      ];
>  
> +    services.udev.packages = [ pkgs.nut ];

> which to my eye looks wrong-ish, as the ipmi device is only tangentially related to the nut package. I did not expect this rule.

Do you think we should exclude this rule until we know better that it should be included? I'm open to doing this if needed!

> * `62-nut-usbups.rules` - which looks fine to my eye. Maybe `nobody` should be some other group. But these rules are scoped nicely.

I can confirm that adding this dev rule does work properly (even though the group is listed as `nobody` it shows up as `nogroup` at runtime but this appears intentional/correct from my searches)
