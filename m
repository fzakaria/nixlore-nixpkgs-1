From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kinfocenter: hardcode paths for additional tools
Date: Sun, 07 Jul 2024 09:18:10 +0000
Message-ID: <324357.rc1667646279@nixpkgs.nixlore.dev>
In-Reply-To: <324357.rc1667417393@nixpkgs.nixlore.dev>
References: <324357@nixpkgs.nixlore.dev> <324357.rc1667417393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324357#discussion_r1667646279
X-GitHub-Login: SuperSandro2000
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

It's a one line script and I wanted to avoid drawing in fwupd as that is kinda useless without the module and doesn't work on every hardware.
Also it depends on was to much gnome things it shouldn't really need.
