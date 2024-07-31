From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-editor: init at 25.3.0
Date: Wed, 31 Jul 2024 09:45:38 +0000
Message-ID: <317557.rc1698227944@nixpkgs.nixlore.dev>
In-Reply-To: <317557.patch.4f2b5f378856@nixpkgs.nixlore.dev>
References: <317557@nixpkgs.nixlore.dev> <317557.patch.4f2b5f378856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317557#discussion_r1698227944
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-editor/package.nix b/pkgs/by-name/au/auto-editor/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +      yt_dlp = lib.getExe yt-dlp;
> +    })
> +  ];
> +
> +  postPatch = ''
> +    # pyav is a fork of av, but has since been un-forked
> +    substituteInPlace pyproject.toml \
> +        --replace-fail '"pyav' '"av'

I don't understand upstream: https://github.com/WyattBlue/auto-editor/pull/485
