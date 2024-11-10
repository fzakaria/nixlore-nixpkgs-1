From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Sun, 10 Nov 2024 10:34:43 +0000
Message-ID: <354543.rc1835652158@nixpkgs.nixlore.dev>
In-Reply-To: <354543.rc1835514991@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev> <354543.rc1835514991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#discussion_r1835652158
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerd-fonts/update.js b/pkgs/data/fonts/nerd-fonts/update.js
> @@ -0,0 +1,74 @@
> [...]
> +        })();
> +
> +        return ({
> +            pname: pname,
> +            attrName: convertAttrName(pname),
> +            dirName: font.patchedName.replaceAll(/\s+/gu, ""),
> +            originalName: font.unpatchedName,
> +            declaresRFN: font.RFN,

> What is the issue exactly?

RFNs are so-called because they are _reserved_ for the original fonts. Those authors do not want the authors of Nerd Fonts or something, and thus us, use the original names in our releases.

> I don't think so. You already have prefetched the fonts in order to calculate their hashes. You can use `nix-prefetch-url --print-path` to get the path to the font file.

Ah. I forgot that. I'll try something to grab them. But it seems not to be so vital to this package, so maybe I'll put it in another PR once this one is merged. (But then the `quickjs` code would not be much saner than its Bash alternative due to the lack of handy libraries, and Node would be a better choice despite of its size.)

> BTW why do you use `fetchzip` and not `fetchurl`? I guess it also relates to the usage of `--unpack` in the `nix-prefetch-url` call?

Because the upstream provide the fonts in both `.tar.xz` and `.zip` formats. We choose the former because they are more compact, but essentially they have no difference in contents:

```sh
❯ nix-prefetch-url --unpack --print-path https://github.com/ryanoasis/nerd-fonts/releases/download/v3.2.1/BigBlueTerminal.tar.xz
1vlfidbvz0kl9cvyb5hfy1ng1vb76ax2gilnjhw7pgnhb10y9rmg
/nix/store/wf48d6kvza6iksdjxhzxdpagc38yd3nw-BigBlueTerminal.tar.xz
```

```sh
❯ nix-prefetch-url --unpack --print-path https://github.com/ryanoasis/nerd-fonts/releases/download/v3.2.1/BigBlueTerminal.zip
1vlfidbvz0kl9cvyb5hfy1ng1vb76ax2gilnjhw7pgnhb10y9rmg
/nix/store/i0ip32m5wxgawd2j895sb941306pal1m-BigBlueTerminal.zip
```

Using the hashes of unpacked contents ensures that if the upstream were to stop providing the `tar` balls, we could just change the predicate of the filter, and should not need to rebuild the whole package set.

> At the moment, I think that `declaresRFN` can be removed (Please tell me if you see any values in it).

To be honest, I agree that they are actually redundant. But after all they do no harm, and probably parts of the licenses. Should get removed indeed if the size float is unacceptable for Nixpkgs.

> I'd also suggest to put the logic of convertAttrName in Nix, but it is not that important as well, as it is very readable at the moment.

I agree.
