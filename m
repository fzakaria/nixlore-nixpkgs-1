From: "dpk" <dpk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] racket-bin: init at 8.16, maintainers: add dpk
Date: Sat, 22 Mar 2025 16:20:33 +0000
Message-ID: <386715.rc2008807193@nixpkgs.nixlore.dev>
In-Reply-To: <386715.rc2008789554@nixpkgs.nixlore.dev>
References: <386715@nixpkgs.nixlore.dev> <386715.rc2008789554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386715#discussion_r2008807193
X-GitHub-Login: dpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/racket/bin.nix b/pkgs/development/interpreters/racket/bin.nix
> @@ -0,0 +1,72 @@
> [...]
> +    */
> +    license = with lib.licenses; [
> +      asl20
> +      mit
> +    ];
> +    maintainers = with lib.maintainers; [ dpk ];
> +    mainProgram = "racket";
> +    platforms = lib.platforms.darwin;

Because the raison d’être of this package is that the source build on Darwin is unreliable. The normal `racket` package is fine on Linux. Also, the Linux binaries aren’t distributed as Apple DMGs so the build steps would be completely different.
