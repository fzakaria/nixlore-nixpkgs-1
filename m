From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: add stdenv passthru chapter
Date: Fri, 31 May 2024 18:17:24 +0000
Message-ID: <315909.rc1622796765@nixpkgs.nixlore.dev>
In-Reply-To: <315909.rc1620838035@nixpkgs.nixlore.dev>
References: <315909@nixpkgs.nixlore.dev> <315909.rc1620838035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315909#discussion_r1622796765
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/passthru.chapter.md b/doc/stdenv/passthru.chapter.md
> @@ -0,0 +1,253 @@
> [...]
> +```
> +
> +Much of the passthru's power comes from two features:
> +- You can access passthru attributes as if they were set inside a derivation (e.g. `hello.baz.value1`).
> +- These values are not passed to the builder, so you can change them without triggering a rebuild.
> +
> +One example of the passthru's power is how it enables us to associate the package for an interpreter Python or Ruby with a set of modules built for that specific interpreter (e.g., `python.pkgs` and `ruby.gems`) and to build runtime environments with a collection of those modules (e.g., (`python.withPackages`)[#python.withpackages-function] and `ruby.withPackages`).
> +

Is this trying to say that `python.pkgs` and `python.withPackages` are defined in `python.passthru`? If so it should be explicit.
