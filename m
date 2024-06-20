From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbfc-linux: init at 0.1.15
Date: Thu, 20 Jun 2024 15:34:03 +0000
Message-ID: <296199.rc1647776884@nixpkgs.nixlore.dev>
In-Reply-To: <296199.rc1558080348@nixpkgs.nixlore.dev>
References: <296199@nixpkgs.nixlore.dev> <296199.rc1558080348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296199#discussion_r1647776884
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nb/nbfc-linux/package.nix b/pkgs/by-name/nb/nbfc-linux/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +  ];
> +  configureFlags = [
> +    "--prefix=${placeholder "out"}"
> +    "--sysconfdir=${placeholder "out"}/etc"

> Yes having the conf in `/etc/nbfc/nbfc.json` would make more sense but im not sure how to achieve that

Normally a package can not place anything in directories outside the nix store. To copy a file to `/etc` subdirs you need to use `environment.etc` NixOS option. You can add a NixOS module to do that!
