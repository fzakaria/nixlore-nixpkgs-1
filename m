From: "uxodb" <uxodb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sddm-astronaut: 1.0 -> 1.0-unstable-2025-01-05
Date: Tue, 14 Jan 2025 10:18:31 +0000
Message-ID: <372568.rc1914574514@nixpkgs.nixlore.dev>
In-Reply-To: <372568.rc1914324574@nixpkgs.nixlore.dev>
References: <372568@nixpkgs.nixlore.dev> <372568.rc1914324574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372568#discussion_r1914574514
X-GitHub-Login: uxodb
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

I like the idea, but it wont work because the strings arent enclosed in quotes. Unless you want me to hardcode the values or enclose all strings with quotes with another sed, but that might not be a good idea and would defeat the purpose, not so sure about the desktop entry specs. If you have another idea, let me know. In case not, ive added the comment. Thanks for the input.
