From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv/cross-compilation: Add 'Using `-static` outside a `isStatic` platform'
Date: Sun, 13 Oct 2024 04:31:38 +0000
Message-ID: <344985.rc1798022292@nixpkgs.nixlore.dev>
In-Reply-To: <344985.patch.3f144b1aa0a2@nixpkgs.nixlore.dev>
References: <344985@nixpkgs.nixlore.dev> <344985.patch.3f144b1aa0a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344985#discussion_r1798022292
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
> @@ -181,6 +181,26 @@ Example of an error which this fixes.
> [...]
> +{
> +  buildInputs = lib.optionals (stdenv.hostPlatform.libc == "glibc") [ stdenv.cc.libc.static ];
> +}
> +```
> +
> +Example of an error which this fixes.
> +
> +`cannot find -lm: No such file or directory`

Let's also add `-lc` as its common one too
