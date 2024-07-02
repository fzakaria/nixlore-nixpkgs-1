From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia.withPackages: fix for overrides not in a registry
Date: Tue, 02 Jul 2024 22:54:57 +0000
Message-ID: <324004.c2204623213@nixpkgs.nixlore.dev>
In-Reply-To: <324004@nixpkgs.nixlore.dev>
References: <324004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324004#issuecomment-2204623213
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce such a failure @angela-dang-src, can you provide more info such as the platform and error message?

I usually test by going to a Nixpkgs checkout and running a command like this:

```shell
nix run --impure --expr 'with import ./. {}; ((julia.withPackages) ["Distributions"])'
```

EDIT: oh, you're probably just running into #319149. You'll need to pick up the fix that was landed in https://github.com/NixOS/nixpkgs/pull/324003, or just use `julia_19` in your expression.
