From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamtk: init at 6.16
Date: Sat, 04 Nov 2023 22:28:01 +0000
Message-ID: <265461.rc1382474080@nixpkgs.nixlore.dev>
In-Reply-To: <265461.patch.cfbef4c5ee1b@nixpkgs.nixlore.dev>
References: <265461@nixpkgs.nixlore.dev> <265461.patch.cfbef4c5ee1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265461#discussion_r1382474080
X-GitHub-Login: peterhoeg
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

This is a bit iffy. I'd much prefer something like:
```sh
substituteInPlace lib/App.pm \
  --replace /usr/bin/freshclam ${lib.getBin clamav}/bin/freshclam \
  --replace /usr/bin/sigtool ${lib.getBin clamav}/bin/sigtool
```
and so on for the others

If you are dependent on specific line numbers, it gets really painful to maintain
