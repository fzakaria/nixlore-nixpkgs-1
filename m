From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcap: init at 2.0
Date: Sat, 20 Jan 2024 16:55:34 +0000
Message-ID: <282133.rc1460546140@nixpkgs.nixlore.dev>
In-Reply-To: <282133.patch.f948faf059f1@nixpkgs.nixlore.dev>
References: <282133@nixpkgs.nixlore.dev> <282133.patch.f948faf059f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282133#discussion_r1460546140
X-GitHub-Login: h7x4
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

This feels like it would've been reasonable to be able to build on darwin and bsd as well, but we would have to swap out the sed statements or something. Upstream only seem to specify `unix`. Is there a reason you're limiting it to `x86_64` and `x86`?
