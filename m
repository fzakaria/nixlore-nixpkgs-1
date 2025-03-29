From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: arandr
Date: Sat, 29 Mar 2025 01:23:44 +0000
Message-ID: <383869.c2762970230@nixpkgs.nixlore.dev>
In-Reply-To: <383869@nixpkgs.nixlore.dev>
References: <383869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383869#issuecomment-2762970230
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I used fetchgit with the ssh and hash, which I learnt from a publication in nixos discourse channel, but returned empty directory. I then passed it the http and it supplied me with a sha. However, it still refused to build. Returning invalid object:

It would be helpful to not only share the error output, but also your input - I'm not sure what went wrong here.

In `arandr.nix`, you can:

```
  src = fetchFromGitLab {
    owner = "arandr";
    repo = "arandr";
    rev = version;
    hash = "sha256-nQtfOKAnWKsy2DmvtRGJa4+Y9uGgX41BeHpd9m4d9YA=";
  };
```

> Meanwhile, I saw dh_strip_nondetrminism command use for Debian system. Don't know if nix has something similar but am not sure. So I was wondering, is there a way to decompress the manpage .1.gz file, use regex to search for the timestamp pattern (using the pattern on the diffoscope), remove it and the recompress applying the gzip -n option that compresses without timestamp. Just wondering out loud.

Possibly, but I'd first investigate if we can generate it without a timestamp in the first place, rather than fixing it 'after-the-fact'.
