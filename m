From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add defaultTo
Date: Sun, 24 Nov 2024 16:47:10 +0000
Message-ID: <357681.c2496103191@nixpkgs.nixlore.dev>
In-Reply-To: <357681@nixpkgs.nixlore.dev>
References: <357681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357681#issuecomment-2496103191
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After sleeping on it, my favorite so far is definitely `fallback`:
> 
> ```nix
> lib.fallback foo.bar.baz "default"
> ```
> 
> I read it as: fallback `foo.bar.baz` on `"default"`. I don't feel like it lacks bias.

Does it make sense to reverse the arguments?

```nix
map (lib.fallback "default") [ "a" null "b" null ]
```

This could be made clearer in the name, too, like `lib.fallbackTo` or `lib.defaultTo`.
