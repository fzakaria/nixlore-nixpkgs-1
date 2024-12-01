From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlivePackages: add homepage
Date: Sun, 01 Dec 2024 19:09:27 +0000
Message-ID: <321744.rc1864986650@nixpkgs.nixlore.dev>
In-Reply-To: <321744.rc1650924334@nixpkgs.nixlore.dev>
References: <321744@nixpkgs.nixlore.dev> <321744.rc1650924334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321744#discussion_r1864986650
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

I switched `hasCalatogue` to default. The same trick can now be used to change `hasRunfiles` and omit `sha512.run` accordingly (not done here, to keep the PR on topic).
