From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replaceStdenv ignores all stdenvAdapters and stdenv overrides
Date: Mon, 01 Apr 2024 19:14:08 +0000
Message-ID: <300579.c2030386621@nixpkgs.nixlore.dev>
In-Reply-To: <300579@nixpkgs.nixlore.dev>
References: <300579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300579#issuecomment-2030386621
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually just realized that `ccacheStdenv` seems to ignore `stdenvAdapters` already, even without using it in `replaceStdenv`.

For example, if you try to do this, it doesn't change the linker to `mold` as expected:

```nix
stdenv = stdenvAdapters.useMoldLinker ccacheStdenv;
```

However, if you write it this way, it does work as expected:

```nix
stdenv = ccacheStdenv.override {
  stdenv = stdenvAdapters.useMoldLinker stdenv;
};
````

I think the original issue still stands however, and perhaps a fix for the `ccacheStdenv` would need to be addressed separately. Or maybe there is a common underlying cause.

Anyway, I hope someone with more understanding of the `stdenv` override machinery has some ideas about this.
