From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.buildPythonPackage: Separate runtime & build time dependencies
Date: Sun, 01 Sep 2024 00:38:50 +0000
Message-ID: <271597.rc1739941057@nixpkgs.nixlore.dev>
In-Reply-To: <271597.rc1739930921@nixpkgs.nixlore.dev>
References: <271597@nixpkgs.nixlore.dev> <271597.rc1739930921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271597#discussion_r1739941057
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -206,17 +206,22 @@ build inputs (see "Specifying dependencies"). The following are of special
> [...]
> +* `dependencies ? []`: Aside from propagating dependencies,
>    `buildPythonPackage` also injects code into and wraps executables with the
>    paths included in this list. Items listed in `install_requires` go here.
> +* `optional-dependencies ? { }`: Optional feature flagged dependencies.  Items listed in `extras_requires` go here.
> +
> +Aside from propagating dependencies,
> +  `buildPythonPackage` also injects code into and wraps executables with the
> +  paths included in this list. Items listed in `extras_requires` go here.

fix is out for review here: https://github.com/NixOS/nixpkgs/pull/322267
