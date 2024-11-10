From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Sun, 10 Nov 2024 01:54:31 +0000
Message-ID: <354543.rc1835560332@nixpkgs.nixlore.dev>
In-Reply-To: <354543.rc1835514991@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev> <354543.rc1835514991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#discussion_r1835560332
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

According to the [Guideline](https://github.com/NixOS/nixpkgs/tree/master/pkgs#package-naming), it is expected that the `pname`

> _should_ be identical to the upstream package name.

and the attribute name of a new package

> _should_ be the same as the value in `pname`.

And according to the upstream [script for generating Homebrew casks](https://github.com/ryanoasis/nerd-fonts/blob/master/bin/scripts/generate-casks.sh), the package name was determined with
```sh
caskbasename=$(jq -r ".fonts[] | select(.folderName == \"${basename}\") | .caskName" "${scripts_root_dir}/lib/fonts.json" | head -n 1)
#...
caskname="font-${caskbasename}-nerd-font"
```
Moreover, there is such copyright issue I referred [above](https://github.com/NixOS/nixpkgs/pull/354543#discussion_r1835480927).

So IMO it would be best to just use `caskName` for `pname` as well as the attribute name.

On the other hand, getting the corresponding family name for each of the fonts is not so trivial a task. According to the same upstream script ([lines](https://github.com/ryanoasis/nerd-fonts/blob/master/bin/scripts/generate-casks.sh#L78)), it would need `fc-query` as well as _the font files_ available.
