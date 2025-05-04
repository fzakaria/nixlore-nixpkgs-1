From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcov: init at 1.16
Date: Sun, 04 May 2025 10:51:07 +0000
Message-ID: <393729.rc2072583834@nixpkgs.nixlore.dev>
In-Reply-To: <393729.patch.067205043b07@nixpkgs.nixlore.dev>
References: <393729@nixpkgs.nixlore.dev> <393729.patch.067205043b07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393729#discussion_r2072583834
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastcov/package.nix b/pkgs/by-name/fa/fastcov/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    ./run_tests.sh
> +
> +    runHook postCheck
> +  '';
> +
> +  postFixup = ''
> +    substituteInPlace $out/bin/.fastcov-wrapped \
> +      --replace-fail "default='gcov'" "default='${libgcc.out}/bin/gcov'"

Small question, why not use `lib.getExe' libgcc "gcov"`?
