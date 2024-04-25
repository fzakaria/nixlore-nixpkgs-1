From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ringracers: init at 2.3
Date: Thu, 25 Apr 2024 16:57:54 +0000
Message-ID: <306820.rc1579835887@nixpkgs.nixlore.dev>
In-Reply-To: <306820.patch.e6fe91d18677@nixpkgs.nixlore.dev>
References: <306820@nixpkgs.nixlore.dev> <306820.patch.e6fe91d18677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306820#discussion_r1579835887
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ringracers/package.nix b/pkgs/by-name/ri/ringracers/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +      name = "Ring Racers";
> +      exec = finalAttrs.pname;
> +      icon = finalAttrs.pname;
> +      comment = "Kart racing mod based on SRB2";
> +      desktopName = name;
> +      genericName = name;
> +      startupWMClass = ".ringracers-wrapped";
> +      categories = [ "Game" ];

I think using `finalAttrs.pname` is not correct, as the actual files don't match `pname` if the `pname` is overwritten for some reason. I'd just put the `"ringracers"` literal string instead.

The `name` attibute is the name of the `.desktop` file created, so it would be `Ring Racers.desktop`. IMO having spaces in filenames should be avoided.

Not sure whether `genericName` should be set at all, if it's the same as `desktopName`.
