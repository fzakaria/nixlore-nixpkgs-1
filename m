From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redbean: init at 2.2
Date: Fri, 05 Jan 2024 13:40:34 +0000
Message-ID: <278907.rc1442901710@nixpkgs.nixlore.dev>
In-Reply-To: <278907.r1805976914@nixpkgs.nixlore.dev>
References: <278907@nixpkgs.nixlore.dev> <278907.r1805976914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278907#discussion_r1442901710
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/redbean/package.nix b/pkgs/by-name/ra/redbean/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  version = "2.2";
> +
> +  src = fetchurl {
> +    url = "https://redbean.dev/redbean-${version}.com";
> +    sha256 = "db8fc7cc5a7703b7ccb830a366eb69e728fc7892fd3ecc093c089d837aa5b91b";
> +  };
> +
> +  unpackPhase = "cp $src redbean.com";

This isn't really needed? You can simply do `cp $src $out/bin/readbean.com` in your `installPhase`
