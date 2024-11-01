From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _86BoxManagerX: init at 1.7.6.0-e
Date: Fri, 01 Nov 2024 15:51:34 +0000
Message-ID: <307611.rc1825982723@nixpkgs.nixlore.dev>
In-Reply-To: <307611.rc1825735179@nixpkgs.nixlore.dev>
References: <307611@nixpkgs.nixlore.dev> <307611.rc1825735179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307611#discussion_r1825982723
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_8/_86BoxManagerX/package.nix b/pkgs/by-name/_8/_86BoxManagerX/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    (substitute {
> +      src = ./fix-paths.patch;
> +      substitutions = [
> +        "--replace"
> +        "@_86Box@"
> +        _86Box
> +      ];
> +    })

Reverted in dfa57fdde5deb1bc59a350d0cb3a2eda75af2179: although this *builds*, the substitution didn't happen as I thought it did. It turns out `substituteAll` silently ignores any variables that don't start with lowercase letters. My personal feeling is that it's better to just fall back to `substitute` directly but if you think it would be better I can change the variable name to start with a lowercase letter instead. (That said, I have no idea what to call the variable.)

I guess I already figured this out, but it's been so long that I entirely forgot.
