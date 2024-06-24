From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlivePackages: add homepage
Date: Mon, 24 Jun 2024 12:09:17 +0000
Message-ID: <321744.rc1650924334@nixpkgs.nixlore.dev>
In-Reply-To: <321744.patch.be23a9eac96b@nixpkgs.nixlore.dev>
References: <321744@nixpkgs.nixlore.dev> <321744.patch.be23a9eac96b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321744#discussion_r1650924334
X-GitHub-Login: veprbl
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

Can we invert this to write only when it's false? It looks like that would save us some lines in tlpdb.nix.
