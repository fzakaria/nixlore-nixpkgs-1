From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] xorg.*: add licensing information
Date: Fri, 28 Jun 2024 08:19:14 +0000
Message-ID: <322521.rc1658338092@nixpkgs.nixlore.dev>
In-Reply-To: <322521.rc1655248253@nixpkgs.nixlore.dev>
References: <322521@nixpkgs.nixlore.dev> <322521.rc1655248253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322521#discussion_r1658338092
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -1,109 +1,725 @@
> [...]
> +        # quite a few files carry this copyright notice:
> +        # > (c) Copyright 1995 FUJITSU LIMITED
> +        # > This is source code modified by FUJITSU LIMITED under the Joint
> +        # > Development Agreement for the CDE/Motif PST.
> +        # commit 5e7d589697755a70fb22d85c6a1ae82b39843e53 removes 2 files
> +        # with the same copyright notice and states:
> +        # > This is unpublished proprietary source code of FUJITSU LIMITED
> +        unfree

In my view, there’s no reason to treat this differently to e.g.

```c
/*
 * Copyright 2024 Author 1
 * Copyright 2024 Author 2
 *
 * […standard MIT licence text…]
 */
```

It’s true that the licence text says TOSHIBA specifically, but only in terms of e.g. non‐advertisement and warranty disclaimer, not in terms of the basic copyright grant. The copyright notice being in a separate comment block, without any statement of differing licence terms or reservation of rights, doesn’t indicate any negation of the licence terms.

You could object that there’s no explicit statement that Fujitsu also releases its code under that licence, but that also applies to the very conventional example I gave – whether the owner of the copyright releases their work under the licence isn’t really determined by that, although I would consider contributing to a file with an existing FOSS licence notice without explicitly reserving rights to be an indicator of intent in that regards. For instance, GitHub pull requests like this one are assumed to be licensed under the project’s licence despite usually not containing any notice of such because the Terms of Service obligate the submitting user to agree to this (and also presumably because the intent is also just obvious, regardless of your feelings on the enforceability of website ToSes). I presume that there were agreements between Toshiba and Fujitsu that lead to it being released under a FOSS licence to begin with – either at the time it was written or as part of a later opening up of the code.

I think under the general presumption (that we can’t avoid in a huge distribution project such as this) that code which says it is licensed a certain way should be treated that way unless there is strong reason to believe otherwise, there’s no cause for concern here, especially given that we know that Fujitsu did explicitly put a proprietary disclaimer on other files that they may not have wanted released. (Although, even then I sort of suspect that it was just a hold‐over notice that they forgot to remove when deciding to release code, and only removed from the modern codebase out of caution because the pre‐Unicode locale files were obsolete anyway.) Maybe someone on the X.org side knows the full history here about what was going on 30 years ago though…
