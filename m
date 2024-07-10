From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dendropy: 4.5.1 -> 5.0.2
Date: Wed, 10 Jul 2024 21:57:02 +0000
Message-ID: <326199.rc1673098303@nixpkgs.nixlore.dev>
In-Reply-To: <326199.patch.0c288176f849@nixpkgs.nixlore.dev>
References: <326199@nixpkgs.nixlore.dev> <326199.patch.0c288176f849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326199#discussion_r1673098303
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dendropy/default.nix b/pkgs/development/python-modules/dendropy/default.nix
> @@ -4,42 +4,39 @@
> [...]
> +  nativeCheckInputs = [ pytestCheckHook ];
>  
>    pythonImportsCheck = [ "dendropy" ];
>  
> -  meta = with lib; {
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {

Removes a `with lib;`
