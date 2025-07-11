From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .gitattributes: manage CRLF handling
Date: Fri, 11 Jul 2025 16:54:59 +0000
Message-ID: <424336.rc2201305091@nixpkgs.nixlore.dev>
In-Reply-To: <424336.rc2200908522@nixpkgs.nixlore.dev>
References: <424336@nixpkgs.nixlore.dev> <424336.rc2200908522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424336#discussion_r2201305091
X-GitHub-Login: MattSturgeon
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

> I would personally prefer that there's some way to catch new CRLF files instead of auto normalizing,

I was going to comment the same.

But now I see that patches are excluded and nixpkgs-review has been run, I think it is fine to migrate all files now in a treewide.

Patches are the only case _I_ can think of that may legitimately need to use CRLF in nixpkgs. If nixpkgs-review is happy with the other cases then I'm happy.
