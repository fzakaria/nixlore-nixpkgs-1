From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Mon, 18 Nov 2024 14:07:57 +0000
Message-ID: <354543.c2483150259@nixpkgs.nixlore.dev>
In-Reply-To: <354543@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#issuecomment-2483150259
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe
>
> ```nix
> with builtins; filter (p: elem "<font family>" p.families) (attrValues pkgs.nerd-fonts)
> ```
Hmm nice. Perhaps this should be documented in a comment near where we put the font families strings in the JSON file.

> * Relatively sane in syntax (compared to Python that is not very functional, and JS that has too many special cases and noises),
>
>   * Has a small closure size in Nixpkgs.
>
> I won't mind if you have a better choice. :)

Personally I'd prefer Bash as the first choice, and Python as the 2nd, as I think Python's syntax _is_ sane, but I agree that if you want to build a JSON file iteratively then Bash is a no-go.

> Now that people have accepted `emacsPackages` that has no descriptions except for those manually maintained, and `nodePackages` that doesn't care the guideline too much, I don't find it worthy to maintain each font package separately.

Well first of all now with `build{Node,Pnpm}Package` and related tools `nodePackages` should be removed at some point. But I too think that not following the `meta.description` guidelines shouldn't be too painful. Perhaps we can prefix each original description with `Nerd Font: ` and it would be good enough?

> and licenses to ours would be better.

As for that detail, perhaps it shouldn't be too hard to simply build a map between their licenses and our `lib.licenses` attributes. For reference, there are only 15 licenses to translate:
```
      "licenseId": "OFL-1.1-no-RFN",
      "licenseId": "BSD-3-Clause",
      "licenseId": "MIT",
      "licenseId": "OFL-1.1-RFN",
      "licenseId": "Apache-2.0",
      "licenseId": "CC-BY-SA-4.0",
      "licenseId": "Bitstream-Vera",
      "licenseId": "BSD-3-Clause-Clear",
      "licenseId": "WTFPL",
      "licenseId": "Bitstream-Vera AND MIT",
      "licenseId": "LicenseRef-VicFieger",
      "licenseId": "LicenseRef-Monofur",
      "licenseId": "MIT OR OFL-1.1-no-RFN",
      "licenseId": "OFL-1.1-no-RFN or LGPL-2.1-only",
      "licenseId": "LicenseRef-UbuntuFont",
```
If we'd be able to accomodate the licenses and the description into our `meta` attributes, I wouldn't mind much if we won't maintain separate Nix expressions per font. Still though, I'd very much like to have some way to not update all fonts or none of them. Could you make please the updating a bit more modular? I was thinking of the following scheme:

- Put each font information in a separate JSON file, where the file name is the attribute name.
- Make it possible, perhaps via a separate script, to update hashes / attributes given a specific JSON file - this way it'd be easier to debug and modify the behavior of the licenses and description translations.
- Use something similar to the way `lib.pipe` is used in `top-level/nerd-fonts.nix` in [my PR](https://github.com/NixOS/nixpkgs/pull/355681), to iterate all JSON files and generate a package set - perhaps `newScope` is indeed not required if that is the plan.
