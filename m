From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] update jetbrains toolbox to latest version
Date: Wed, 03 Jul 2024 18:59:10 +0000
Message-ID: <324337.r2157157628@nixpkgs.nixlore.dev>
In-Reply-To: <324337@nixpkgs.nixlore.dev>
References: <324337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324337#pullrequestreview-2157157628
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This update doesn't seem right.

It's the first time that I have saw a update only update the version without hash at the same time.

Did you build this package locally?
via nix-build . -A jetbrains-toolbox  or something else ?

and by the ways, using sha256 as param of fetch is not recommanded anymore
considerate to change it into hash and SRI hash (which could generate via `nix hash to-sri --type sha256 $(nix-prefetch-url <URL>)`.
```diff
-    sha256 = "sha256-5dgtaqi9cMpEoSl3MRaHWzCA8ktU5Mgjvt9CnBzr1ME=";
+   hash = "sha256- ... ";
```
