From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: add section about replaced/stubbed/avoided packages
Date: Tue, 10 Jun 2025 23:21:29 +0000
Message-ID: <336775.rc2138913145@nixpkgs.nixlore.dev>
In-Reply-To: <336775.patch.7af1facfb9b7@nixpkgs.nixlore.dev>
References: <336775@nixpkgs.nixlore.dev> <336775.patch.7af1facfb9b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336775#discussion_r2138913145
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -2210,9 +2210,22 @@ The following rules are desired to be respected:
> [...]
> +Some dependencies do not make sense inside a nix build and should be completely avoided or replaced by a stub.
> +Below you find a listing of the most common ones.
> +
> +| Package | Replacement | Reason |
> +|---------|-------------|--------|
> +| cmake | `python3Packages.cmake` (stub) | The package normally downloads cmake from the internet. The stub provides our cmake with the usual setup hook. |
> +| ninja | `python3Packages.ninja` (stub) | The package normally downloads ninja from the internet. The stub provides our ninja with the usual setup hook. |
> +| pytest-cov | `python3Packages.pytest-cov-stub` | coverage is only useful for developers. |

```suggestion
| pytest-cov | `python3Packages.pytest-cov-stub` | coverage is mainly useful for development not distribution. |
```
