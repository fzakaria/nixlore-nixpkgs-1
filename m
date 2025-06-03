From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: 2024-final -> 2025.20250603
Date: Tue, 03 Jun 2025 11:35:57 +0000
Message-ID: <413558.rc2123545408@nixpkgs.nixlore.dev>
In-Reply-To: <413558.patch.09d42ce87255@nixpkgs.nixlore.dev>
References: <413558@nixpkgs.nixlore.dev> <413558.patch.09d42ce87255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413558#discussion_r2123545408
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -150,7 +151,7 @@ let
>          tl2nix = ./tl2nix.sed;
>        }
>        ''
> -        xzcat "$tlpdbxz" | sed -rn -f "$tl2nix" | uniq > "$out"
> +        xzcat "$tlpdbxz" | sed -rn -f "$tl2nix" | uniq | ${lib.getExe nixfmt-rfc-style} > "$out"

Now using `nixfmt` here to solve formatting/testing issue
