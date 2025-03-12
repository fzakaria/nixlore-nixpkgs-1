From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqld: remove Cargo.lock, fix build, 0.24.18 -> 0.24.32
Date: Wed, 12 Mar 2025 10:23:56 +0000
Message-ID: <389119.rc1991151107@nixpkgs.nixlore.dev>
In-Reply-To: <389119.rc1990457970@nixpkgs.nixlore.dev>
References: <389119@nixpkgs.nixlore.dev> <389119.rc1990457970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389119#discussion_r1991151107
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqld/package.nix b/pkgs/by-name/sq/sqld/package.nix
> @@ -53,13 +61,25 @@ rustPlatform.buildRustPackage rec {
> [...]
>    doCheck = false;
>  
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.version = testers.testVersion {
> +      package = sqld;
> +      command = "sqld --version";
> +    };

Not `nativeInstallCheckInputs`?  https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook
