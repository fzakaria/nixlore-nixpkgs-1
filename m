From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dkjson
Date: Sat, 05 Oct 2024 15:43:40 +0000
Message-ID: <345965.c2395097159@nixpkgs.nixlore.dev>
In-Reply-To: <345965@nixpkgs.nixlore.dev>
References: <345965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345965#issuecomment-2395097159
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, weird... the difference seems to be between using `pkgs.fetchurl` and `builtins.fetchurl`:

```nix
pkgs.fetchurl {
  url = "http://dkolf.de/dkjson-lua/dkjson-2.8.tar.gz";
  # hash = "sha256-JOjNO+uRwchh63uz+8m9QYu/+a1KpdBHGBYlgjajFTI=";
  sha256 = "0chmlcv8498n313x19aampwvz2s1pp4zpcvvxdhwihcixcxwvs14";
}

builtins.fetchurl {
  url = "http://dkolf.de/dkjson-lua/dkjson-2.8.tar.gz";
  sha256 = "0js9z5ja3ws1i9gj2m673459rwm0gadxbf86mcif7d8286h61yh9";
}
```

The updater generates a hash for `builtins.fetchurl`, but we're using `pkgs.fetchurl`. It looks the `builtins.fetchurl` one gives a tarball without gzip compression.

I wonder if dkolf.de is generating the tarball on request and deciding whether to add compression based on the headers passed? If it is, we probably should be using `fetchzip` instead.
