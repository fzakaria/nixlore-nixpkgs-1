From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cbmc: 6.4.0 -> 6.4.1, fix darwin, drop unnecessary cadical dependency
Date: Sat, 11 Jan 2025 12:02:35 +0000
Message-ID: <372193.rc1911985069@nixpkgs.nixlore.dev>
In-Reply-To: <372193.rc1908830550@nixpkgs.nixlore.dev>
References: <372193@nixpkgs.nixlore.dev> <372193.rc1908830550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372193#discussion_r1911985069
X-GitHub-Login: xokdvium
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

I think in general it's discouraged to rely on `pname` (e.g. in src https://github.com/NixOS/nixpkgs/issues/277994). I think it applies in this case as well. More fitting would be `meta.mainProgram`, but `cbmc` doesn't have a primary binary. Being a bit more explicit in this case doesn't hurt.
