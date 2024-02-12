From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmax: init at 4.5.2
Date: Mon, 12 Feb 2024 17:40:49 +0000
Message-ID: <285338.rc1486544998@nixpkgs.nixlore.dev>
In-Reply-To: <285338.rc1485924495@nixpkgs.nixlore.dev>
References: <285338@nixpkgs.nixlore.dev> <285338.rc1485924495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285338#discussion_r1486544998
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/km/kmax/package.nix b/pkgs/by-name/km/kmax/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/paulgazz/kmax";
> +    description = "Linux Kconfig constraint SAT/SMT solver";
> +    license = with lib.licenses; [ gpl2Plus ];
> +    mainProgram = "kmax";
> +    maintainers = with lib.maintainers; [ AndersonTorres ];
> +    sourceProvenance = with lib.sourceTypes; [ fromSource ];

The problem is:

> A package with no meta.sourceProvenance set implies it has no known sourceTypes other than fromSource.

And we know that all sources from this particular package are Python source files.

In this sense, I interpret this as "if fromSource is present, then we are sure that everything is human-readable  source files; else, it can be a mix of source, binaries, bytecodes etc.".
