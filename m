From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ups: fix shutting down the UPS from primary monitors
Date: Wed, 13 Dec 2023 19:13:32 +0000
Message-ID: <273397.rc1425779497@nixpkgs.nixlore.dev>
In-Reply-To: <273397.rc1423234696@nixpkgs.nixlore.dev>
References: <273397@nixpkgs.nixlore.dev> <273397.rc1423234696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273397#discussion_r1425779497
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/ups.nix b/nixos/modules/services/monitoring/ups.nix
> @@ -590,6 +590,7 @@ in
>        "d /var/lib/nut 700"
>      ];
>  
> +    services.udev.packages = [ pkgs.nut ];

> Do you think we should exclude this rule until we know better that it should be included? I'm open to doing this if needed!

Yeah, I do think so. Should just be an `rm` in the `installPhase` somewhere.
