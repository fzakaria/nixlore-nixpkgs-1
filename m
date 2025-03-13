From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] slepc: init at 3.22.2
Date: Thu, 13 Mar 2025 23:24:47 +0000
Message-ID: <389678.rc1994423469@nixpkgs.nixlore.dev>
In-Reply-To: <389678.patch.1cde35aa8fd6@nixpkgs.nixlore.dev>
References: <389678@nixpkgs.nixlore.dev> <389678.patch.1cde35aa8fd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389678#discussion_r1994423469
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
> @@ -174,10 +174,14 @@ stdenv.mkDerivation rec {
>    # the library is installed and available.
>    doInstallCheck = true;
>    installCheckTarget = "check_install";
> -  nativeInstallCheckInputs = [ mpiCheckPhaseHook ];
> +  nativeInstallCheckInputs = [
> +    mpiCheckPhaseHook
> +  ] ++ lib.optional pythonSupport python3Packages.pythonImportsCheckHook;

Use `lib.optionals`
