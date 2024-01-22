From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcap: init at 2.0
Date: Mon, 22 Jan 2024 13:09:17 +0000
Message-ID: <282133.rc1461840065@nixpkgs.nixlore.dev>
In-Reply-To: <282133.rc1460546140@nixpkgs.nixlore.dev>
References: <282133@nixpkgs.nixlore.dev> <282133.rc1460546140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282133#discussion_r1461840065
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastcap/package.nix b/pkgs/by-name/fa/fastcap/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    description = "Multipole-accelerated capacitance extraction program";
> +    longDescription = ''
> +      Fastcap is a capacitance extraction program based on a
> +      multipole-accelerated algorithm.'';
> +    homepage = "https://www.rle.mit.edu/cpg/research_codes.htm";
> +    license = licenses.mit; # see "src/fastcap.c"
> +    maintainers = with maintainers; [ fbeffa ];
> +    platforms = intersectLists (platforms.linux) (platforms.x86_64 ++ platforms.x86);

Different OS seems to require different `Makefile` and only can check on `Linux`. Limiting to `x86_64` and `x86` was a leftover from another derivation from a program of the same MIT group from which I started. I've removed the restriction.
