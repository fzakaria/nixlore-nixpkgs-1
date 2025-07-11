From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .gitattributes: manage CRLF handling
Date: Fri, 11 Jul 2025 14:41:39 +0000
Message-ID: <424336.rc2200908522@nixpkgs.nixlore.dev>
In-Reply-To: <424336.patch.0296ededd054@nixpkgs.nixlore.dev>
References: <424336@nixpkgs.nixlore.dev> <424336.patch.0296ededd054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424336#discussion_r2200908522
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.gitattributes b/.gitattributes
> @@ -18,3 +18,15 @@ nixos/modules/module-list.nix merge=union
> [...]
>  ci/OWNERS linguist-language=CODEOWNERS
> +
> +# Avoid munging line endings when using Git for Windows, and instead keep files
> +# using LF line endings.  This particularly affects scripts committed in the
> +# nixpkgs repository.
> +#
> +# See https://github.com/NixOS/nixpkgs/issues/423762 for historical context.
> +* text=auto eol=lf

Just for my understanding:
- `text=auto` forces all line-endings *in the repo* to be LF.
- `eol=lf` forces all line-endings *in the working directory* to be LF.

Correct?
