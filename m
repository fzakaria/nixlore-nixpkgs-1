From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polymc-unwrapped: init at 7.0, polymc: init at 7.0
Date: Thu, 17 Apr 2025 09:46:36 +0000
Message-ID: <369915.rc2048616095@nixpkgs.nixlore.dev>
In-Reply-To: <369915.rc2009001925@nixpkgs.nixlore.dev>
References: <369915@nixpkgs.nixlore.dev> <369915.rc2009001925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369915#discussion_r2048616095
X-GitHub-Login: hustlerone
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

Prism has had more work done in having the launcher find mangohud.

This has been a roadblock for me when testing the performance (F3 menu in minecraft is terrible) on both launchers because PolyMC did not work for me on my distro back then (was it arch? Gentoo? I don't remember)
