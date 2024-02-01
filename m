From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update environment helpers in dockerTools docs, add fakeNss section
Date: Thu, 01 Feb 2024 09:10:19 +0000
Message-ID: <285223.rc1474072327@nixpkgs.nixlore.dev>
In-Reply-To: <285223.rc1472579372@nixpkgs.nixlore.dev>
References: <285223@nixpkgs.nixlore.dev> <285223.rc1472579372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285223#discussion_r1474072327
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
> @@ -902,102 +902,192 @@ The `name` argument is the name of the derivation output, which defaults to `fro
> [...]
> +It is similar to [`fakeNss`](#sssec-pkgs-dockerTools-helpers-fakeNss), but only sets up a `root` user with different values for the home directory and the shell to use, in addition to setting up files for [PAM](https://en.wikipedia.org/wiki/Linux_PAM) and a {manpage}`login.defs(5)` file.
> +Due to how it sets up everything for `shadow` to work, you can add any extra users and/or groups yourself with its utilities.
> +
> +Since it is a script, this should be used with other dockerTools functions in attributes that expect scripts.
> +See [](#ex-dockerTools-shadowSetup-buildImage) and [](#ex-dockerTools-shadowSetup-buildLayeredImage) for how to do that.
> +
> +:::{.note}
> +It is recommended to use either `fakeNss` or `shadowSetup` depending on your use case, but not both.

It depends on how you use them. For example, using both with `buildLayeredImage` doesn't break, but it breaks with `buildImage`. I'll update the language to make it a bit stronger.
