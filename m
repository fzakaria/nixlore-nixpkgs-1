From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluelog: init at 1.1.2
Date: Tue, 07 Jan 2025 16:40:53 +0000
Message-ID: <371343.rc1905761762@nixpkgs.nixlore.dev>
In-Reply-To: <371343.rc1905624142@nixpkgs.nixlore.dev>
References: <371343@nixpkgs.nixlore.dev> <371343.rc1905624142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371343#discussion_r1905761762
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluelog/package.nix b/pkgs/by-name/bl/bluelog/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  checkPhase = ''
> +    $out/bin/bluelog -h > /dev/null
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp bluelog $out/bin/bluelog
> +  '';

The makefile wants to download something from the internet. I'm assuming this is bad in the nix ways as its non reproducible. What should I do? https://github.com/MS3FGX/Bluelog/blob/1.1.2/gen_oui.sh
