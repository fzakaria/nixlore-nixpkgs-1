From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-pages: restore `$out/bin` to fix `nix-shell -p man-pages`
Date: Tue, 07 May 2024 08:24:28 +0000
Message-ID: <308363.c2097731225@nixpkgs.nixlore.dev>
In-Reply-To: <308363@nixpkgs.nixlore.dev>
References: <308363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308363#issuecomment-2097731225
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM (didn't test).

Should be as easy as running:

```
$ nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/266f40a5ccf5ce7ab6b211c42cb237c1be2493b2.tar.gz -p man-pages
$$ man x25
```

> Is there a reason not to add this to the other two manual packages?

It's slightly easier to review and fix a regression when it's local to a single package.

I suggest filing fixes for other packages separately. I suspect it's a lot more than just two. Each fix will require at least light testing.
