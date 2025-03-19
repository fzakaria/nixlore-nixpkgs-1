From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: use hash instead of sha256 attribute for fetchHex and buildHex
Date: Wed, 19 Mar 2025 13:47:57 +0000
Message-ID: <389523.r2698501365@nixpkgs.nixlore.dev>
In-Reply-To: <389523@nixpkgs.nixlore.dev>
References: <389523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389523#pullrequestreview-2698501365
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This does allow users of `sha256` to continue to function, albeit it in a noisy way as the package I tested on has dozens of calls. If we must deprecate this, then the warning message should indicate where it comes from and we should probably open issues on all the generators.

Unfortunately, as mentioned previously it's not straightforward to `s/sha256/hash` due to the use of bare sha256 hashes.

```
┃        error: hash '25eee6d67df61960cf6a794239566599b09e17e668d3700247bc498638152521' does not include a type, nor is the type otherwise known from context
```

That means this change would require all generators to compute nix hashes instead of copying them directly from the `mix.lock`/`rebar.lock` dependency hash as they can do now.
