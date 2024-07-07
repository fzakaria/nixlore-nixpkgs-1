From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kinfocenter: hardcode paths for additional tools
Date: Sun, 07 Jul 2024 13:10:12 +0000
Message-ID: <324357.rc1667690966@nixpkgs.nixlore.dev>
In-Reply-To: <324357.rc1667417393@nixpkgs.nixlore.dev>
References: <324357@nixpkgs.nixlore.dev> <324357.rc1667417393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324357#discussion_r1667690966
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/plasma/kinfocenter/default.nix b/pkgs/kde/plasma/kinfocenter/default.nix
> @@ -1,30 +1,69 @@
> [...]
> -      xdpyinfo = lib.getExe xdpyinfo;
> -    })
> +    } // tools))
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace kcms/firmware_security/fwupdmgr.sh \
> +      --replace-fail " aha " " ${lib.getExe aha} "

I'm not sure if `fwupdmgr security` needs the daemon?
