From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: fix nixpkgs-manual not being built under `index.html`
Date: Wed, 23 Apr 2025 10:27:50 +0000
Message-ID: <400816.c2823831931@nixpkgs.nixlore.dev>
In-Reply-To: <400816@nixpkgs.nixlore.dev>
References: <400816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400816#issuecomment-2823831931
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I fail to understand how this is fixing the original issue, care to elaborate a bit more?

So this derivation, in its current state, will not work, as it is generated with `nixos-render-docs` with the `index.html` final positional argument, which generates the HTML under `index.html`. This also makes the inner anchor links generate under `index.html`. 

If you pass in `manual.html` to `nixos-render-docs`, you get an error, as `doc/redirects.json` have not been updated yet with `manual.html` (they still reference `index.html`), so the builder fails with:
```console
       >     If you moved content, add its new location as the first element of the redirects mapping.
       >     Please update doc/redirects.json or nixos/doc/manual/redirects.json!
```

The solution that was found to this "problem" was to move `index.html` to `manual.html` after generating it, which obviously breaks the derivation because this does not update the inner anchor links, who still reference `index.html`.

We have two options here (I went with 1):

1. Keep the manual generation under `index.html`
2. Generate the manual under `manual.html`, and also update `doc/redirects.json` 

Considering `nixpkgs-manual` is meant to either be hosted on a server or accessed locally, I think it makes sense to keep it under `index.html` as it's a single page website.
