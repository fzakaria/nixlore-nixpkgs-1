From: "DaniD3v" <DaniD3v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sddm-astronaut: 1.0 -> 1.0-unstable-2025-01-05
Date: Tue, 14 Jan 2025 06:46:52 +0000
Message-ID: <372568.rc1914324574@nixpkgs.nixlore.dev>
In-Reply-To: <372568.patch.0f3466491132@nixpkgs.nixlore.dev>
References: <372568@nixpkgs.nixlore.dev> <372568.patch.0f3466491132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372568#discussion_r1914324574
X-GitHub-Login: DaniD3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/sddm-astronaut/default.nix b/pkgs/data/themes/sddm-astronaut/default.nix
> @@ -3,37 +3,44 @@
> [...]
> +      sedString = "ConfigFile=Themes/";
>      in
>      ''
>        mkdir -p ${basePath}
>        cp -r $src/* ${basePath}
>      ''
> +    + lib.optionalString (embeddedTheme != "astronaut") ''
> +      sed -i "s|^${sedString}.*\\.conf$|${sedString}${embeddedTheme}.conf|" ${basePath}/metadata.desktop

See the comment in the github thread
