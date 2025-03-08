From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bender: init at 0.28.1
Date: Sat, 08 Mar 2025 09:21:20 +0000
Message-ID: <388149.rc1986037345@nixpkgs.nixlore.dev>
In-Reply-To: <388149.patch.edbce77c4558@nixpkgs.nixlore.dev>
References: <388149@nixpkgs.nixlore.dev> <388149.patch.edbce77c4558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388149#discussion_r1986037345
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

can this be performed during checkPhase ?
