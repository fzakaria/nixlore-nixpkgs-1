From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprgui: 0.1.8 -> 0.1.9
Date: Tue, 26 Nov 2024 15:22:40 +0000
Message-ID: <357029.rc1858745393@nixpkgs.nixlore.dev>
In-Reply-To: <357029.patch.6b75aa3623ac@nixpkgs.nixlore.dev>
References: <357029@nixpkgs.nixlore.dev> <357029.patch.6b75aa3623ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357029#discussion_r1858745393
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprgui/package.nix b/pkgs/by-name/hy/hyprgui/package.nix
> @@ -12,33 +12,39 @@
> [...]
>      glib
>      cairo
>      pango
>      gtk4
>    ];
>  
> +  prePatch = ''
> +    sed -i 's/usr\/bin/bin/g' hyprgui.desktop

```suggestion
    substituteInPlace hyprgui.desktop \
    	--replace-fail "/usr/bin/" ""
```
