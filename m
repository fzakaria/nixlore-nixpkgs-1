From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bender: init at 0.28.1
Date: Sat, 08 Mar 2025 12:08:44 +0000
Message-ID: <388149.rc1986066116@nixpkgs.nixlore.dev>
In-Reply-To: <388149.rc1986037345@nixpkgs.nixlore.dev>
References: <388149@nixpkgs.nixlore.dev> <388149.rc1986037345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388149#discussion_r1986066116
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

Yeah, it'd just be a bit uglier having to figure out the right path in `target/` rather than using `$out/bin`.

Is there an advantage to using checkPhase instead of installCheckPhase?
