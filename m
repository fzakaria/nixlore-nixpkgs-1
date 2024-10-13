From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Sun, 13 Oct 2024 14:01:50 +0000
Message-ID: <287852.rc1798357088@nixpkgs.nixlore.dev>
In-Reply-To: <287852.rc1717088784@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.rc1717088784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1798357088
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/factor.section.md b/doc/languages-frameworks/factor.section.md
> @@ -0,0 +1,187 @@
> [...]
> +image.
> +
> +As per factor convention, your vocabulary `foo.factor` must be in a directory of
> +the same name in addition to one of the previously mentioned vocabulary roots,
> +e.g. `extra/foo/foo.factor`.
> +
> +All extra factor vocabularies reside in
> +`pkgs/development/compilers/factor-lang/scope.nix`.

@ShamrockLee I finally came around to update the PR. I added the bresenham library as a show-case and added painter in the manual as an example (It is not mature enough to be packaged). I also solved the issue of "propagated" inputs. So, vocabularies (factor libraries) that need certain libraries or binaries in the runtime can propagate this to consuming applications. Depending on a vocabulary automatically depends on the necessary libraries and binaries as well.
