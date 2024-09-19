From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: add section about replaced/stubbed/avoided packages
Date: Thu, 19 Sep 2024 23:56:27 +0000
Message-ID: <336775.rc1767715197@nixpkgs.nixlore.dev>
In-Reply-To: <336775.patch.7af1facfb9b7@nixpkgs.nixlore.dev>
References: <336775@nixpkgs.nixlore.dev> <336775.patch.7af1facfb9b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336775#discussion_r1767715197
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -2021,9 +2021,22 @@ The following rules are desired to be respected:
> [...]
> +Below you find a listing of the most common ones.
> +
> +| Package | Replacement | Reason |
> +|---------|-------------|--------|
> +| cmake | cmake (stub) | The package normally downloads cmake from the internet. The stub provides our cmake with the usual setup hook. |
> +| ninja | ninja (stub) | The package normally downloads ninja from the internet. The stub provides our ninja with the usual setup hook. |
> +| pytest-cov | pytest-cov-stub | coverage is only useful for developers. |
> +| pytest-runner | | Dependencies cannot be downloaded and should be provided through nativeCheckInputs. |

```suggestion
| cmake | `python3Packages.cmake` (stub) | The package normally downloads cmake from the internet. The stub provides our cmake with the usual setup hook. |
| ninja | `python3Packages.ninja` (stub) | The package normally downloads ninja from the internet. The stub provides our ninja with the usual setup hook. |
| pytest-cov | `python3Packages.pytest-cov-stub` | coverage is only useful for developers. |
| pytest-runner | - | Dependencies cannot be downloaded and should be provided through nativeCheckInputs. |
```
