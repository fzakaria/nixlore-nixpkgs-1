From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bender: init at 0.28.1
Date: Sat, 08 Mar 2025 20:02:07 +0000
Message-ID: <388149.rc1986144871@nixpkgs.nixlore.dev>
In-Reply-To: <388149.rc1986037345@nixpkgs.nixlore.dev>
References: <388149@nixpkgs.nixlore.dev> <388149.rc1986037345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388149#discussion_r1986144871
X-GitHub-Login: kirillrdy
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

they serve different purpose 

https://nixos.org/manual/nixpkgs/unstable/#ssec-check-phase
`checkPhase` is the usual place to run tests

https://nixos.org/manual/nixpkgs/unstable/#var-stdenv-doInstallCheck

is used to test that package was installed correctly

from manual, there is a note that `postInstallCheck` will not run during crosscompilation

as for `having to figure out the right path`, those tests already use `BENDER="cargo run--"` so it will just work during `checkPhase`

also, when overriding phases you need to run pre and post phase hooks

https://nixos.org/manual/nixpkgs/unstable/#sec-stdenv-phases

```
When overriding a phase, for example installPhase, it is important to start with runHook preInstall and end it with runHook postInstall, otherwise preInstall and postInstall will not be run. Even if you don’t use them directly, it is good practice to do so anyways for downstream users who would want to add a postInstall by overriding your derivation.
```
