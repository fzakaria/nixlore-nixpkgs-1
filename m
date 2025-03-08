From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bender: init at 0.28.1
Date: Sat, 08 Mar 2025 21:39:25 +0000
Message-ID: <388149.rc1986160032@nixpkgs.nixlore.dev>
In-Reply-To: <388149.rc1986037345@nixpkgs.nixlore.dev>
References: <388149@nixpkgs.nixlore.dev> <388149.rc1986037345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388149#discussion_r1986160032
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bender/package.nix b/pkgs/by-name/be/bender/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-fV4pWSRNlXCdnpeDgg3QW8s1Ixd1LEY8qP/Pb4t5xdc=";
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ gitMinimal ];
> +  installCheckPhase = ''
> +    patchShebangs --build tests
> +    BENDER="$out/bin/bender" tests/run_all.sh

> from manual, there is a note that `postInstallCheck` will not run during crosscompilation

That's the case for `checkPhase` as well.

> as for `having to figure out the right path`, those tests already use `BENDER="cargo run--"` so it will just work during `checkPhase`

That will end up having to rebuild everything, since it's asking for a debug build when what we have is a release build.

The path in `target/` should be shorter than adding `--offline --profile=... --target=...` anyway, it's just `target/${stdenv.hostPlatform.rust.cargoShortTarget}/$cargoBuildType/bender`.

> also, when overriding phases you need to run pre and post phase hooks
> 
> https://nixos.org/manual/nixpkgs/unstable/#sec-stdenv-phases
> 
> ```
> When overriding a phase, for example installPhase, it is important to start with runHook preInstall and end it with runHook postInstall, otherwise preInstall and postInstall will not be run. Even if you don’t use them directly, it is good practice to do so anyways for downstream users who would want to add a postInstall by overriding your derivation.
> ```

Oops, I forgot about those.
