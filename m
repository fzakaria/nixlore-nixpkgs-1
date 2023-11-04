From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamtk: init at 6.16
Date: Sat, 04 Nov 2023 22:29:53 +0000
Message-ID: <265461.rc1382474160@nixpkgs.nixlore.dev>
In-Reply-To: <265461.patch.cfbef4c5ee1b@nixpkgs.nixlore.dev>
References: <265461@nixpkgs.nixlore.dev> <265461.patch.cfbef4c5ee1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265461#discussion_r1382474160
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clamtk/package.nix b/pkgs/by-name/cl/clamtk/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    # Set the correct paths for clamav programs
> +    sed -i lib/App.pm -e  "93s@.*@        : \'${clamavpath}/freshclam\';@"
> +    sed -i lib/App.pm -e "114s@.*@        : \'${clamavpath}/sigtool\';@"
> +    sed -i lib/App.pm -e "123s@.*@        : \'${clamavpath}/clamscan\';@"
> +    sed -i lib/App.pm -e "134s@.*@        : \'${clamavpath}/clamdscan\';@"
> +
> +    # Icons path
> +    sed -i lib/App.pm -e "s@path->{ images } =.*@path->{ images } = '$out/share/pixmaps';@"

Same as above. Just substitute the path. `/usr/share/pixmaps` to `$out/share/pixmaps`.
