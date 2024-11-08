From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pandera: init at 0.20.4
Date: Fri, 08 Nov 2024 16:53:17 +0000
Message-ID: <354391.rc1834737334@nixpkgs.nixlore.dev>
In-Reply-To: <354391.rc1834084489@nixpkgs.nixlore.dev>
References: <354391@nixpkgs.nixlore.dev> <354391.rc1834084489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354391#discussion_r1834737334
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandera/default.nix b/pkgs/development/python-modules/pandera/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +        #modin-ray = [
> +        #  modin
> +        #  ray
> +        #];
> +        #modin-dask = [
> +        #  modin
> +        #  dask-dataframe
> +        #];

Yes, they're optional, hence in optional-dependencies; most are commented out because `modin` is not in Nixpkgs as per the comment; `pyspark` is commented out because it currently does not define `optional-dependencies.connect`.  I'll add a comment to that effect.
