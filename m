From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.skanpage does not support OCR even though tesseract is installed
Date: Mon, 27 May 2024 15:40:45 +0000
Message-ID: <315039.c2133718135@nixpkgs.nixlore.dev>
In-Reply-To: <315039@nixpkgs.nixlore.dev>
References: <315039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315039#issuecomment-2133718135
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it's a clunky design. You'll have to do something like
`pkgs.kdePackages.skanpage.override { tesseractLanguages = [ "eng" ]; }`

I guess the languages are listed at
https://github.com/NixOS/nixpkgs/blob/20d5e902db240050f9fe1ee627f4a0168193c52a/pkgs/applications/graphics/tesseract/languages.nix#L158-L286

Installing `tesseract` separately will do nothing here.
