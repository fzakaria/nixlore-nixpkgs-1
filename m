From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.skanpage does not support OCR even though tesseract is installed
Date: Mon, 27 May 2024 21:43:40 +0000
Message-ID: <315039.c2134073932@nixpkgs.nixlore.dev>
In-Reply-To: <315039@nixpkgs.nixlore.dev>
References: <315039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315039#issuecomment-2134073932
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This will rebuild skanpage, right?

Yeah, that's why I find it clunky... it would be nice to have a wrapper package instead to prevent such rebuilds.

> I tried the following (and several variations

`tesseractLanguages` accepts a list of strings, while `pkgs.tesseract.languages` is an attrset.
Normally you would select the individual languages you want.
If you really want to have _all_ languages available, you could do something like `tesseractLanguages = builtins.attrNames pkgs.tesseract.languages`, though I don't know the disk requirements of such a setup offhand.
