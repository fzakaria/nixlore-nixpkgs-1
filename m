From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mplcursors: init at 0.6
Date: Sat, 07 Dec 2024 21:22:57 +0000
Message-ID: <361795.rc1874565918@nixpkgs.nixlore.dev>
In-Reply-To: <361795.rc1873422171@nixpkgs.nixlore.dev>
References: <361795@nixpkgs.nixlore.dev> <361795.rc1873422171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361795#discussion_r1874565918
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mplcursors/default.nix b/pkgs/development/python-modules/mplcursors/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  pythonImportsCheck = [ "mplcursors" ];
> +
> +  meta = with lib; {
> +    description = "Interactive data selection cursors for Matplotlib";
> +    homepage = "https://github.com/anntzer/mplcursors";
> +    license = licenses.zlib;
> +    maintainers = with maintainers; [ gm6k ];

Thanks for reviewing and for the suggestion. Do you have more information on why the suggested `meta` expression would be preferable? I'm asking because I also had the exact opposite (moving `lib` into a `with` clause) suggested in another PR, and looking at the whole package tree, `meta = with lib; {...}` seems to be very well-used.
