From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlivePackages: add homepage
Date: Tue, 25 Jun 2024 18:37:20 +0000
Message-ID: <321744.rc1653347667@nixpkgs.nixlore.dev>
In-Reply-To: <321744.rc1650924334@nixpkgs.nixlore.dev>
References: <321744@nixpkgs.nixlore.dev> <321744.rc1650924334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321744#discussion_r1653347667
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/tl2nix.sed b/pkgs/tools/typesetting/tex/texlive/tl2nix.sed
> @@ -37,38 +37,52 @@ $a}
> [...]
> +    }
> +
> +    s/^.*$//
> +    N
> +    s/^\ncatalogue-/catalogue-/
> +    t next-cat
> +    # flag that package has a catalogue entry
> +    i\  hasCatalogue = true;

I have been meaning to ask, since it applies to `hasRunfiles = true;` as well, and emitting a line in the *absence* of some data is quite tricky. I can only think of the following:
- more sed dark magic (save the presence of catalogue, runfiles, sha512 of runfiles in the hold space, print the appropriate boolean once we reach the end of each package)
- use nix-instantiate to run a nix function on it
- ignore the issue, it should compress well anyway...
