From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyradio: Disable update check
Date: Wed, 01 May 2024 22:36:09 +0000
Message-ID: <305537.rc1586892361@nixpkgs.nixlore.dev>
In-Reply-To: <305537.patch.d9d9938d3dfe@nixpkgs.nixlore.dev>
References: <305537@nixpkgs.nixlore.dev> <305537.patch.d9d9938d3dfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305537#discussion_r1586892361
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pyradio/default.nix b/pkgs/applications/audio/pyradio/default.nix
> @@ -28,6 +28,11 @@ python3Packages.buildPythonApplication rec {
>      rich
>    ];
>  
> +  postPatch = ''
> +    # Disable update check
> +    sed -i 's/distro = None/distro = NixOS/' pyradio/config

```suggestion
    substituteInPlace pyradio/config \
      --replace-fail "distro = None" "distro = NixOS"
```
