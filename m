From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluelog: init at 1.1.2
Date: Wed, 08 Jan 2025 12:15:02 +0000
Message-ID: <371343.rc1907093638@nixpkgs.nixlore.dev>
In-Reply-To: <371343.rc1905624142@nixpkgs.nixlore.dev>
References: <371343@nixpkgs.nixlore.dev> <371343.rc1905624142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371343#discussion_r1907093638
X-GitHub-Login: lucasew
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

If there isn't a option to change PREFIX or something like that the way to go is patching.
