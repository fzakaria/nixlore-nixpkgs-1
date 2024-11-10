From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Sun, 10 Nov 2024 09:27:13 +0000
Message-ID: <354543.rc1835637343@nixpkgs.nixlore.dev>
In-Reply-To: <354543.rc1835514991@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev> <354543.rc1835514991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#discussion_r1835637343
X-GitHub-Login: doronbehar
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

> According to the [Guideline](https://github.com/NixOS/nixpkgs/tree/master/pkgs?rgh-link-date=2024-11-10T01%3A54%3A31Z#package-naming), it is expected that the `pname`
> 
> > _should_ be identical to the upstream package name.
> 
> and the attribute name of a new package
> 
> > _should_ be the same as the value in `pname`.

Hmmm... Yea the guidelines. I guess you are correct.

> Moreover, there is such copyright issue I referred [above](https://github.com/NixOS/nixpkgs/pull/354543#discussion_r1835480927).

What is the issue exactly?

> On the other hand, getting the corresponding family name for each of the fonts is not so trivial a task.

I don't think so. You already have prefetched the fonts in order to calculate their hashes. You can use `nix-prefetch-url --print-path` to get the path to the font file.

> It is the logic of Nix that each hash is corresponding to a fixed-output derivation, and thus a URL (not so strictly, though, since we use `fetchzip`). Pairing the hash and the URL together in the "manifest" ensures and emphasizes the connection.

BTW why do you use `fetchzip` and not `fetchurl`? I guess it also relates to the usage of `--unpack` in the `nix-prefetch-url` call?

> Also, from the perspective of programming, now that we have the JSON for all the information of a release, why should we instead use a _fixed_ URL template which would have to be _repeated_ twice, in `update.js` as well as `default.nix`?

OK You have a point. I don't think it is a big deal to construct this URL in two different ways, but this is not that important.

In general my goal was to reduce the amount of attributes in the JSON file. At the moment, I think that `declaresRFN` can be removed (Please tell me if you see any values in it). I'd also suggest to put the logic of `convertAttrName` in Nix, but it is not that important as well, as it is very readable at the moment.
