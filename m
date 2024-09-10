From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] hyperv-daemons: fix fcopy build and nixfmt-rfc-style
Date: Tue, 10 Sep 2024 15:31:10 +0000
Message-ID: <337600.rc1752206969@nixpkgs.nixlore.dev>
In-Reply-To: <337600.rc1752135185@nixpkgs.nixlore.dev>
References: <337600@nixpkgs.nixlore.dev> <337600.rc1752135185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337600#discussion_r1752206969
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hyperv-daemons/default.nix b/pkgs/os-specific/linux/hyperv-daemons/default.nix
> @@ -61,21 +78,30 @@ let
> [...]
>  
> -    install -Dm444 ${service "fcopy" "file copy (FCOPY)"        "hv_fcopy" } $system/hv-fcopy.service
> -    install -Dm444 ${service "kvp"   "key-value pair (KVP)"     "hv_kvp"   } $system/hv-kvp.service
> -    install -Dm444 ${service "vss"   "volume shadow copy (VSS)" "hv_vss"   } $system/hv-vss.service
> +    install -Dm444 ${
> +      service "${
> +        fcopy_name
> +      }" "file copy (FCOPY)" "/sys/bus/vmbus/devices/eb765408-105f-49b6-b4aa-c123b64d17d4/uio"

https://github.com/torvalds/linux/blob/bc83b4d1f08695e85e85d36f7b803da58010161d/tools/hv/hv_fcopy_uio_daemon.c#L40
