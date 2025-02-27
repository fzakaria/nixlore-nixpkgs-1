From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quarto: rendering to pdf with xelatex (default) fails because libfontconfig.so.1 and libfreetype.so.6 libraries are not found
Date: Thu, 27 Feb 2025 02:13:46 +0000
Message-ID: <385330.c2686656739@nixpkgs.nixlore.dev>
In-Reply-To: <385330@nixpkgs.nixlore.dev>
References: <385330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385330#issuecomment-2686656739
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may know this already, but this is probably happening because you're using a LaTex distribution which isn't a part of the nix store. 

The easiest way I know to render your example is with the following:

```
nix-shell -p pkgs.quarto pkgs.texliveSmall
```

Your question may be more, why isn't nix including a distribution of LaTex with quarto by default? It's something we could consider, however it feels like a lot to include by default when it's not *strictly* necessary. What does the non-nix version of quarto do when it doesn't detect LaTex? If I recall, it suggests one like tinytex?
