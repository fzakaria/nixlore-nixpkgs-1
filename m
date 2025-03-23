From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polymc-unwrapped: init at 7.0, polymc: init at 7.0
Date: Sun, 23 Mar 2025 03:34:25 +0000
Message-ID: <369915.rc2009001925@nixpkgs.nixlore.dev>
In-Reply-To: <369915.patch.c057d91dd697@nixpkgs.nixlore.dev>
References: <369915@nixpkgs.nixlore.dev> <369915.patch.c057d91dd697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369915#discussion_r2009001925
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc/package.nix b/pkgs/by-name/po/polymc/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +  mangohud-lib = symlinkJoin {
> +    name = "mangohud-lib";
> +    paths = [ mangohud ];
> +    postBuild = ''
> +      mv $out/lib/mangohud/* $out/lib
> +      rmdir $out/lib/mangohud
> +    '';
> +  };

This should "just work" without modification, unless Prism and Poly have diverged a lot in this way. Were you having problems with just passing `mangohud` directly? Maybe related to https://github.com/NixOS/nixpkgs/pull/384791?
