From: "phijor" <phijor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] agda: fixes for 2.8.0
Date: Wed, 16 Jul 2025 10:16:18 +0000
Message-ID: <424180.r3024102399@nixpkgs.nixlore.dev>
In-Reply-To: <424180@nixpkgs.nixlore.dev>
References: <424180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424180#pullrequestreview-3024102399
X-GitHub-Login: phijor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Great simplification, I like it! I can confirm that all packages still build:

```console
$ nix build '.#agda.tests.allPackages' --print-out-paths
/nix/store/21yp3amv4qsn10ddcvjdybq0kgpki99l-agdaWithPackages-2.8.0
```

I have tested this on a non-trivial library that depends on `cubical`, and so far have encountered only one issue: The library imports some `*/Everything.agda` modules, and therefore fails to build with `cubical` from `nixpkgs`, but not with the official release. I think depending on those modules is wrong, but I suppose we should ask upstream whether they consider them to be part of the public API of their library.

Reviewed-by: phijor <phijor@users.noreply.github.com>
