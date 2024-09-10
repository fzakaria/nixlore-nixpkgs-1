From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperv-daemons: fix fcopy build and nixfmt-rfc-style
Date: Tue, 10 Sep 2024 13:27:02 +0000
Message-ID: <332346.rc1751967975@nixpkgs.nixlore.dev>
In-Reply-To: <332346.patch.64e18ca9ffa1@nixpkgs.nixlore.dev>
References: <332346@nixpkgs.nixlore.dev> <332346.patch.64e18ca9ffa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332346#discussion_r1751967975
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hyperv-daemons/default.nix b/pkgs/os-specific/linux/hyperv-daemons/default.nix
> @@ -61,21 +78,30 @@ let
> [...]
>      system=$lib/lib/systemd/system
>  
> -    install -Dm444 ${service "fcopy" "file copy (FCOPY)"        "hv_fcopy" } $system/hv-fcopy.service
> -    install -Dm444 ${service "kvp"   "key-value pair (KVP)"     "hv_kvp"   } $system/hv-kvp.service
> -    install -Dm444 ${service "vss"   "volume shadow copy (VSS)" "hv_vss"   } $system/hv-vss.service
> +    install -Dm444 ${
> +      service "${
> +        fcopy_name

It was already a string
