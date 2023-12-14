From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfcpu: 0.5.0 -> 0.6.0
Date: Thu, 14 Dec 2023 09:57:00 +0000
Message-ID: <273438.rc1426493822@nixpkgs.nixlore.dev>
In-Reply-To: <273438.rc1425855888@nixpkgs.nixlore.dev>
References: <273438@nixpkgs.nixlore.dev> <273438.rc1425855888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273438#discussion_r1426493822
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pdfcpu/default.nix b/pkgs/applications/graphics/pdfcpu/default.nix
> @@ -2,16 +2,36 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "sha256-dEAlOKjNXL7zqlll6lqGmbopjdplDR3ewMMNu9TMsmw=";
> +    hash = "sha256-410DIdsPXKMxnBL+1KX/DIPktqoB/ZxgF5GXEiqLcbw=";
> +    leaveDotGit = true;
> +    postFetch = ''
> +      cd "$out"
> +      git rev-parse HEAD > $out/COMMIT
> +      date -u -d "@$(git log -1 --pretty=%ct)" "+%Y-%m-%dT%H:%M:%SZ" > $out/SOURCE_DATE_EPOCH

I think that is the canonical definition, yet I've seen folks misuse epoch as seconds sind Jan 1st 1970, i.e. Unix time (and probably have done so myself 😅)
