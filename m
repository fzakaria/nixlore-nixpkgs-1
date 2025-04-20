From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-limiter: fix building with latest rich
Date: Sun, 20 Apr 2025 14:08:57 +0000
Message-ID: <400080.rc2051732811@nixpkgs.nixlore.dev>
In-Reply-To: <400080.rc2051730712@nixpkgs.nixlore.dev>
References: <400080@nixpkgs.nixlore.dev> <400080.rc2051730712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400080#discussion_r2051732811
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-limiter/default.nix b/pkgs/development/python-modules/flask-limiter/default.nix
> @@ -33,6 +34,14 @@ buildPythonPackage rec {
> [...]
> +  patches = [
> +    # permit use of rich < 15 -- remove when updating past 3.12
> +    (fetchpatch {
> +      url = "https://github.com/alisaifee/flask-limiter/commit/008a5c89f249e18e5375f16d79efc3ac518e9bcc.patch";
> +      hash = "sha256-dvTPVnuPs7xCRfUBBA1bgeWGuevFUZ+Kgl9MBHdgfKU=";
> +    })
> +  ];
> +

yeah, that works (it's what I used in my personal flake), but was thinking that we'd want something to drive removal when upstream supports new versions? patch will fail to apply which will force the next updater to remove it, and we won't carry an unnecessary `pythonRelaxDeps` longer than we need to. fine either way though -- I can just swap it.
