From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Sat, 23 Nov 2024 22:11:23 +0000
Message-ID: <354543.c2495669731@nixpkgs.nixlore.dev>
In-Reply-To: <354543@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#issuecomment-2495669731
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > and the update script could be a simple bash script grabbing the latest release's `SHA-256.txt` file and `fonts.json`
> 
> So eventually some sort of "algorithms" are still needed for the script? And the checksums JSON become similar to the one before refactoring, except for the removal of `nix-prefetch-url`...😂

Not running `nix-preferch-url` per font was my main objection to the original design of the large JSON file. My original intention now was to make the update script as minimal as possible,, but I observed your insistence on using a "real" programming language, and it came out pretty nice, especially since converting from the original SHA-256.txt file format to some structured form is easier with Python and JSON v.s with Nix (with `builtins.readFile`), and because it allowed us to filter a bit the information from upstream's files that we vendor.

I pushed a few small improvements to the `update.py` script, that I think you'd easily agree with. The main big improvement I pushed is the support for the `commit` feature of update scripts:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#supported-features

Now you can run the script only with `nix-shell maintainers/scripts/update.nix`. This, and the support for the commit feature, are 2 more good reasons to use a real programming language.

Glad I finally found the time to help with this too :). Waiting to see your approval. Please note how you can `git checkout HEAD^`, and run:

```
nix-shell maintainers/scripts/update.nix --argstr path nerd-fonts --argstr commit true
```

And get the same result.
