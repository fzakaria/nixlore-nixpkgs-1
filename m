From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: add section about replaced/stubbed/avoided packages
Date: Thu, 19 Sep 2024 22:32:41 +0000
Message-ID: <336775.rc1767670205@nixpkgs.nixlore.dev>
In-Reply-To: <336775.rc1729059829@nixpkgs.nixlore.dev>
References: <336775@nixpkgs.nixlore.dev> <336775.rc1729059829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336775#discussion_r1767670205
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -2021,9 +2021,22 @@ The following rules are desired to be respected:
> [...]
> +
> +Some dependencies do not make sense inside a nix build and should be completely avoided or replaced by a stub.
> +Below you find a listing of the most common ones.
> +
> +| Package | Replacement | Reason |
> +|---------|-------------|--------|
> +| cmake | cmake (stub) | The package normally downloads cmake from the internet. The stub provides our cmake with the usual setup hook. |
> +| ninja | ninja (stub) | The package normally downloads ninja from the internet. The stub provides our cmake with the usual setup hook. |

For example with this information people know that they don't need to remove the dependency which would otherwise be necessary because downloading things in the sandbox is well known to not work.
