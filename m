From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrencode: Add support for PIC image type
Date: Sat, 16 Dec 2023 14:03:00 +0000
Message-ID: <274151.c1858826240@nixpkgs.nixlore.dev>
In-Reply-To: <274151@nixpkgs.nixlore.dev>
References: <274151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274151#issuecomment-1858826240
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, definitely.

However I have another issue with this: I'm not convinced that it's a good idea to add a bunch of unreviewed C code to our repos. No offense, but bearing in mind the amount of CVEs in C code from image libraries (imagemagick, libjpeg, etc) I don't think it's wise to apply third-party patches here that didn't even have a review from the authors.

Also, in my experience we don't really apply patches on our own that are not security fixes or changes to make the software runnable under NixOS.

All in all, I'd prefer to reject this[1], but I'll leave the final call to our `qrencode` maintainers.

[1] your best option IMHO is to apply the patch yourself in your config, e.g. via
```nix
{ pkgs, ... }:

{
 environment.systemPackages = [
    (qrencode.overrideAttrs ({ patches ? [], ... }: {
      patches = patches ++ [ ./pic-support.patch ];
    });
  ];
}
```
