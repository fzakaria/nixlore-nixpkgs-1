From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustls-ffi: 0.10.0 -> 0.13.0
Date: Mon, 22 Apr 2024 14:08:58 +0000
Message-ID: <305391.c2069585388@nixpkgs.nixlore.dev>
In-Reply-To: <305391@nixpkgs.nixlore.dev>
References: <305391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305391#issuecomment-2069585388
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Hopefully support for recent version of rustls-ffi will land soon, see https://bz.apache.org/bugzilla/show_bug.cgi?id=67860

FWIW this has landed in-tree but is pending release: https://svn.apache.org/viewvc?view=revision&revision=1917270

I've used this branch to smoke test the change in Nix-land and it worked well :tada: The main wrinkle is that it's tricky to build HTTPD from a src clone and not a released tarball. I had to hack up the apache derivation a bit to clone `apr` sources (using `srcOnly apr` was throwing some weird errors) into `srclib` and then run the `buildconf` script for generating the autotools gunk. Something like [this diff](https://gist.github.com/cpu/45abc3435794028922b037e5427a7723) (_Note; sorry about the reformatting noise, made this quickly & with the wrong vim config loaded_).
