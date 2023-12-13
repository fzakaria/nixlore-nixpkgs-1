From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfcpu: 0.5.0 -> 0.6.0
Date: Wed, 13 Dec 2023 20:39:18 +0000
Message-ID: <273438.rc1425861113@nixpkgs.nixlore.dev>
In-Reply-To: <273438.patch.0f382f309295@nixpkgs.nixlore.dev>
References: <273438@nixpkgs.nixlore.dev> <273438.patch.0f382f309295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273438#discussion_r1425861113
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pdfcpu/default.nix b/pkgs/applications/graphics/pdfcpu/default.nix
> @@ -2,16 +2,36 @@
> [...]
> +  preBuild = ''
> +    ldflags+=" -X main.commit=$(cat COMMIT)"
> +    ldflags+=" -X main.date=$(cat SOURCE_DATE_EPOCH)"
> +  '';
> +
>  
>    # No tests
>    doCheck = false;

Maybe we can make the `installCheckPhase` also grep `$(cat COMMIT)` and `$(SOURCE_DATE)`?
