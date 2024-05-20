From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pythonocc-core: fix build
Date: Mon, 20 May 2024 06:46:30 +0000
Message-ID: <312962.rc1606324261@nixpkgs.nixlore.dev>
In-Reply-To: <312962.rc1606107975@nixpkgs.nixlore.dev>
References: <312962@nixpkgs.nixlore.dev> <312962.rc1606107975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312962#discussion_r1606324261
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythonocc-core/default.nix b/pkgs/development/python-modules/pythonocc-core/default.nix
> @@ -12,11 +12,14 @@
>  , libXext
>  , libXi
>  , libXmu
> -, opencascade-occt
> +, opencascade-occt_7_6

Note the documentation you link to is for 'by-name'.

Requesting the specific version is consistent with `ab2d6f785322ca20cf62779ec206539721d3ba4a`.

There's something to be said for either approach: indeed putting it in `default.nix` changes the override interface, on the other hand, the requirement to have a 7.6 occt is arguably 'local to pythonocc-core', which makes putting it in `python-packages.nix` instead awkward as well.

Let's try converging on the same convention as in by-name though - updated.
