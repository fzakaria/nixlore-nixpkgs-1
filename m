From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stevenblack-blocklist: rev bump and improvements of module + package
Date: Tue, 02 Jul 2024 18:29:46 +0000
Message-ID: <321649.rc1662986297@nixpkgs.nixlore.dev>
In-Reply-To: <321649.rc1658144838@nixpkgs.nixlore.dev>
References: <321649@nixpkgs.nixlore.dev> <321649.rc1658144838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321649#discussion_r1662986297
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stevenblack-blocklist/package.nix b/pkgs/by-name/st/stevenblack-blocklist/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out
> +
> +    cp -R $src $out

Took your advice from this, it brings all alternates and base hosts file into scope, but leaves behind all the extraneous, non-essential things that aren't likely of interest to users.
