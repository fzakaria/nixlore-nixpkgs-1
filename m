From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Fri, 16 Aug 2024 10:52:02 +0000
Message-ID: <287852.rc1719687002@nixpkgs.nixlore.dev>
In-Reply-To: <287852.rc1717088784@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.rc1717088784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1719687002
X-GitHub-Login: ShamrockLee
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

> Yes, it should likely go into `pkgs/top-level`, but I am not sure about the rules that apply for files going there and how the mechanics work to integrate packages from there into the global set.

It seems that no magic is happening there. We only need to move the file and change the path in the `factor-lang-scope =` line in `all-packages.nix`.
