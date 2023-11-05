From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamtk: init at 6.16
Date: Sun, 05 Nov 2023 09:48:39 +0000
Message-ID: <265461.rc1382533025@nixpkgs.nixlore.dev>
In-Reply-To: <265461.rc1382474080@nixpkgs.nixlore.dev>
References: <265461@nixpkgs.nixlore.dev> <265461.rc1382474080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265461#discussion_r1382533025
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clamtk/package.nix b/pkgs/by-name/cl/clamtk/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  preConfigure = "touch Makefile.PL";
> +  doCheck = false;
> +  outputs = [ "out" "man" ];
> +
> +  postPatch = ''
> +    # Set the correct paths for clamav programs
> +    sed -i lib/App.pm -e  "93s@.*@        : \'${clamavpath}/freshclam\';@"

Thanks! Your method is much better. Have replaced `sed` with `substituteInPlace` for all occurrences in `App.pm` as suggested. Also for the icons path. And also managed to do it for `crontab`. Much appreciated as always. Many thanks!
