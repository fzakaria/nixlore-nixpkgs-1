From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.jaxlib: fix bazel hash
Date: Tue, 25 Jun 2024 19:43:52 +0000
Message-ID: <321559.c2189840051@nixpkgs.nixlore.dev>
In-Reply-To: <321559@nixpkgs.nixlore.dev>
References: <321559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321559#issuecomment-2189840051
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol ehhh if the FOD contained references to any other store paths I think we'd have noticed much earlier... but just technically, if you wanted to test for...

> Note2: I have no clue how to verify if that custom overlay could have an impact.

...you could just add some thrash into your openblas; just adding another argument beside `DEBUG=1` would change the path, and thus the reference; you could even actually modify the binaries in `postFixup` in case they're being copied; but again, I think this is a purely hypothetical talk
