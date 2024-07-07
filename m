From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kinfocenter: hardcode paths for additional tools
Date: Sun, 07 Jul 2024 17:17:54 +0000
Message-ID: <324357.rc1667732951@nixpkgs.nixlore.dev>
In-Reply-To: <324357.rc1667417393@nixpkgs.nixlore.dev>
References: <324357@nixpkgs.nixlore.dev> <324357.rc1667417393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324357#discussion_r1667732951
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

I didn't check before but apparently it does

```
$ fwupdmgr security
Failed to connect to daemon: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name is not activatable
```
