From: "orvitpng" <orvitpng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polymc-unwrapped: init at 7.0, polymc: init at 7.0
Date: Wed, 16 Apr 2025 19:55:10 +0000
Message-ID: <369915.rc2047648411@nixpkgs.nixlore.dev>
In-Reply-To: <369915.rc2009001925@nixpkgs.nixlore.dev>
References: <369915@nixpkgs.nixlore.dev> <369915.rc2009001925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369915#discussion_r2047648411
X-GitHub-Login: orvitpng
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

I don't exactly recall my motives for adding this, but I do remember adding this solved *something*. I seem to recall it having something to do with the option to enable MangoHUD within the launcher not being enabled. I don't have a NixOS system to test this on right now, but I can probably get back to you on that in the future.
