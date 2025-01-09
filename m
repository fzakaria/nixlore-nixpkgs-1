From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cbmc: 6.4.0 -> 6.4.1, fix darwin, drop unnecessary cadical dependency
Date: Thu, 09 Jan 2025 13:45:43 +0000
Message-ID: <372193.rc1908830550@nixpkgs.nixlore.dev>
In-Reply-To: <372193.patch.f75cb3c5d52a@nixpkgs.nixlore.dev>
References: <372193@nixpkgs.nixlore.dev> <372193.patch.f75cb3c5d52a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372193#discussion_r1908830550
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

Using `pname` is already the default. I think that you can drop this line.
