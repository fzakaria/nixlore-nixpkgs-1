From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.skanpage does not support OCR even though tesseract is installed
Date: Mon, 27 May 2024 19:38:12 +0000
Message-ID: <315039.c2133976250@nixpkgs.nixlore.dev>
In-Reply-To: <315039@nixpkgs.nixlore.dev>
References: <315039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315039#issuecomment-2133976250
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah it's a clunky design. You'll have to do something like `pkgs.kdePackages.skanpage.override { tesseractLanguages = [ "eng" ]; }`

This will rebuild skanpage, right? Is there an option to change this in nixpkgs, to save me (and probably others who want to use skanpage with OCR) the rebuilds?

----

I tried the following (and several variations with `=` and without, with different names instead of `pkgs.tesseract.languages` that I saw in the tesseract module, ...) in my configuration, but could not get Nix to accept it:
```nix
  pkgs.kdePackages.skanpage.override = {
    tesseractLanguages = pkgs.tesseract.languages;
  };
```

I guess it is not supposed to be done this way. Could you please help and tell me how to set this correctly in my NixOS configuration?
