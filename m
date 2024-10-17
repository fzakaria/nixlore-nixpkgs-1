From: "ritiek" <ritiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piano-rs: init at 0.2.0
Date: Thu, 17 Oct 2024 21:19:06 +0000
Message-ID: <336405.rc1805445392@nixpkgs.nixlore.dev>
In-Reply-To: <336405.rc1804825245@nixpkgs.nixlore.dev>
References: <336405@nixpkgs.nixlore.dev> <336405.rc1804825245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336405#discussion_r1805445392
X-GitHub-Login: ritiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piano-rs/package.nix b/pkgs/by-name/pi/piano-rs/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    python310

Hi! Interesting. I remember having to specify `python310` so I could get the package to build. Otherwise it used to complain about rustbox (which in turn depends on termbox) requiring python to build.

I tried building it without `python310` now and it indeed seems to building fine, weird. Thanks for the review!
