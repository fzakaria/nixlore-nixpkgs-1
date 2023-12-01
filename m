From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.fpdf2: init at 2.7.6
Date: Fri, 01 Dec 2023 15:04:08 +0000
Message-ID: <271076.rc1412221815@nixpkgs.nixlore.dev>
In-Reply-To: <271076.rc1410290596@nixpkgs.nixlore.dev>
References: <271076@nixpkgs.nixlore.dev> <271076.rc1410290596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271076#discussion_r1412221815
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fpdf2/default.nix b/pkgs/development/python-modules/fpdf2/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [ fonttools ];
> +
> +  meta = {
> +    homepage = "https://github.com/py-pdf/fpdf2";
> +    description = "Simple PDF generation for Python";
> +    license = lib.licenses.lgpl3;

The gpl license is complicated, and I check it with the following steps.
Using gpl3 as an example
1. search for the string `later` and check if the source code contains the phrase `version 3 of the License, or (at your option) any later version`.
There may be lines in the header of each file that indicate the license.
If the above statement exists, it is gpl3Plus.
2. If the software is a python module, look for the license in setup.py, setup.cfg, or pyproject.toml.
If it says something like `GPL3+`, it is gpl3Plus.
3. if you don't see any `or later` or `+`, set it to gpl3Only to avoid applying the wrong license.
