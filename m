From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cbmc: 6.4.0 -> 6.4.1, fix darwin, drop unnecessary cadical dependency
Date: Sat, 11 Jan 2025 14:05:57 +0000
Message-ID: <372193.rc1912056061@nixpkgs.nixlore.dev>
In-Reply-To: <372193.rc1908830550@nixpkgs.nixlore.dev>
References: <372193@nixpkgs.nixlore.dev> <372193.rc1908830550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372193#discussion_r1912056061
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cb/cbmc/package.nix b/pkgs/by-name/cb/cbmc/package.nix
> @@ -91,30 +92,36 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  passthru.tests.version = testers.testVersion {
> -    package = cbmc;
> -    command = "cbmc --version";
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;
> +  versionCheckProgram = "${placeholder "out"}/bin/cbmc";

You are right about not relying generally on `pname`, but here it's not really the same.
The hook rightfully defaults to calling the binary of the same name as the package.
`versionCheckProgram`  is only expected to be provided when the binary has a different name than `pname`.
