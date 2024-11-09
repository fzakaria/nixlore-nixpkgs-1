From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Sat, 09 Nov 2024 20:21:55 +0000
Message-ID: <354543.rc1835514991@nixpkgs.nixlore.dev>
In-Reply-To: <354543@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#discussion_r1835514991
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

Hmm this is a boolean, and on a 2nd thought I don't think there is much value in storing these values in Nixpkgs. Now I also see that not all fonts have an RFN according to [upstream's online list](https://www.nerdfonts.com/font-downloads). Not only that, perhaps what I thought earlier that was the RFN, is actually the "font family". Please excuse me for not being clear earlier, but I'd suggest:

Make the `fonts.json` have the following structure:
```
<font-family> = {
  ...
}
```
And these could actually become the `nerd-fonts.<font-family>` attributes, so you won't need `convertAttrName`. I also wonder if there is any value in the `url`? The logic of inferring it from another attribute is pretty trivial and perhaps would be easier to maintain if will be part of `default.nix`.

In general, I'd like to minimize the size of such generated files, and maintain most logic in Nix.
