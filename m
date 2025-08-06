From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] equ: init at 1.2.5
Date: Wed, 06 Aug 2025 05:55:53 +0000
Message-ID: <401394.rc2255937035@nixpkgs.nixlore.dev>
In-Reply-To: <401394.rc2255793874@nixpkgs.nixlore.dev>
References: <401394@nixpkgs.nixlore.dev> <401394.rc2255793874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401394#discussion_r2255937035
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eq/equ/package.nix b/pkgs/by-name/eq/equ/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  # From some reason, wrapping is needed for the GUI - the Go package doesn't
> +  # seem to demand these packages automatically.
> +  nativeBuildInputs = [
> +    makeBinaryWrapper
> +  ];
> +  postInstall = ''
> +    wrapProgram "$out/bin/equ" --prefix LD_LIBRARY_PATH ":" ${

Thanks for the review @Atry, I fixed the trivial suggestions. Are you sure I cannot use `LD_AUDIT` now? It seems to be part of the `ld.so(8)` manual already. I see the potential benefit of #418244 though - for more sophisticated setup not necessarily needed here - with `LD_AUDIT_SEARCH_MOD_CONFIG`.
