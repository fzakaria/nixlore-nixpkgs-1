From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmax: init at 4.5.2
Date: Mon, 12 Feb 2024 09:35:42 +0000
Message-ID: <285338.rc1485924495@nixpkgs.nixlore.dev>
In-Reply-To: <285338.patch.69f2debc286f@nixpkgs.nixlore.dev>
References: <285338@nixpkgs.nixlore.dev> <285338.patch.69f2debc286f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285338#discussion_r1485924495
X-GitHub-Login: SuperSandro2000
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

The documentation about sourceProvenance mentions that an absence of it, means it is to be treated as fromSource. Also I think it was a deliberate design decision to not set it explicitly on every package.

https://github.com/NixOS/nixpkgs/blob/a9ec8d4aa34ad005597cf8e67018c1112c0926e7/doc/stdenv/meta.chapter.md#source-provenance-sec-meta-sourceprovenance
