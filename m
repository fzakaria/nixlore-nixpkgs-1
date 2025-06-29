From: "ilyagr" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unicode-paracode: 2.9 -> 3.2.1, make it work with Python 3.13, add test
Date: Sun, 29 Jun 2025 05:39:31 +0000
Message-ID: <420887.rc2173603854@nixpkgs.nixlore.dev>
In-Reply-To: <420887.rc2173574080@nixpkgs.nixlore.dev>
References: <420887@nixpkgs.nixlore.dev> <420887.rc2173574080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420887#discussion_r2173603854
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unicode-paracode/package.nix b/pkgs/by-name/un/unicode-paracode/package.nix
> @@ -9,18 +9,19 @@
>  
>  python3Packages.buildPythonApplication rec {
>    pname = "unicode";

I'm not sure how this is supposed to work, so I kept it as it was.

The repo garabik/unicode is meant to create two binaries called `unicode` and `paracode`. Of these, the former seems much more useful than the latter.

I'm not sure whether this package even installs `paracode`, but it does seem to install the `paracode.1` manpage. (I might test this more carefully) **Update:** `nix profile install nixpkgs#unicode-paracode` installs both `unicode` and `paracode` binaries. I guess this must be determined by setup.py or something like that.

I would like the `unicode` binary to continue be called `unicode` and not be renamed `unicode-paracode`.

I'd also like `nix run nixpkgs#unicode-paracode -- z` to keep running the `unicode` binary, the same as running `unicode z` after `nix profile install nixpkgs#unicode-paracode`. I'm not sure what configures this.

I'm not sure what changing the `pname` would do, but I'm worried that one of the above things might change.
