From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quarto: rendering to pdf with xelatex (default) fails because libfontconfig.so.1 and libfreetype.so.6 libraries are not found
Date: Fri, 28 Feb 2025 13:35:06 +0000
Message-ID: <385330.c2690666061@nixpkgs.nixlore.dev>
In-Reply-To: <385330@nixpkgs.nixlore.dev>
References: <385330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385330#issuecomment-2690666061
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about that. Everyone is bitten by this experience at least once and now you know! Yeah, I think that's worth adding to the wiki.

 On nixos, if you've got something like tinytex downloaded, it's a little clearer that it's trying to run a binary and it can't.

```
Rendering PDF
running xelatex - 1
  Could not start dynamically linked executable: /home/detroyejr/.TinyTeX/bin/x86_64-linux/xelatex
  NixOS cannot run dynamically linked executables intended for generic
  linux environments out of the box. For more information, see:
  https://nix.dev/permalink/stub-ld
```

Because I assume you're using a non-nixos system, it just fails with the message you've seen. If you remove that directory, you should get the message quarto intends for you to see:

```
No TeX installation was detected.

Please run 'quarto install tinytex' to install TinyTex.
If you prefer, you may install TexLive or another TeX distribution.
```

So, now with that tinytex folder removed try: `nix-shell -p pkgs.quarto pkgs.texliveSmall` again and that should work. `$HOME/.tinytex` is probably the first place it looks so it's not going to use the nix store version until that's gone.
