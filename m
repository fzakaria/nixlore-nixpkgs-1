From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python312Packages.django-allauth: 65.7.0 -> 65.9.0
Date: Sat, 21 Jun 2025 06:27:12 +0000
Message-ID: <418357.rc2159886859@nixpkgs.nixlore.dev>
In-Reply-To: <418357.patch.a1a5c4287cf3@nixpkgs.nixlore.dev>
References: <418357@nixpkgs.nixlore.dev> <418357.patch.a1a5c4287cf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418357#discussion_r2159886859
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
> @@ -260,6 +260,11 @@ python.pkgs.buildPythonApplication rec {
>      "test_same_day_spanish"
>      "test_same_month_spanish"
>      "test_same_year_spanish"
> +
> +    # AssertionError

I am bisecting these since 72 hours ago and putting `AssertionError` here as the cause and not knowing if they break anything in production is insufficient for me.

`AssertionError` basically means `assert <cond>` failed, but that says nothing about the why.

> In any case, when you disable tests, leave a comment explaining not only what the failure is but why the test failure can be ignored for safe distribution with nixpkgs.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-contributing
