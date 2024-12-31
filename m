From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.ansible-compat: 24.9.1 -> 24.10.0
Date: Tue, 31 Dec 2024 14:29:30 +0000
Message-ID: <369664.rc1900138705@nixpkgs.nixlore.dev>
In-Reply-To: <369664.patch.4cb18b646a48@nixpkgs.nixlore.dev>
References: <369664@nixpkgs.nixlore.dev> <369664.patch.4cb18b646a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369664#discussion_r1900138705
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible-compat/default.nix b/pkgs/development/python-modules/ansible-compat/default.nix
> @@ -40,26 +45,26 @@ buildPythonPackage rec {
> [...]
> -      --replace-fail "printenv" "${coreutils}/bin/printenv"
> +      --replace-fail "printenv" "${lib.getExe' coreutils "printenv"}"
>    '';
>  
>    nativeCheckInputs = [
>      ansible-core
>      flaky
> +    git

Why was this needed?
Seems to build fine without it.
