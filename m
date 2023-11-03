From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Fri, 03 Nov 2023 16:27:08 +0000
Message-ID: <263048.rc1381950091@nixpkgs.nixlore.dev>
In-Reply-To: <263048.patch.3aab2bc41924@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.patch.3aab2bc41924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1381950091
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchmetrics/default.nix b/pkgs/development/python-modules/torchmetrics/default.nix
> @@ -40,9 +42,9 @@ buildPythonPackage {
> [...]
>  
>    # Let the user bring their own instance
> -  buildInputs = [
> -    torch
> -  ];
> +  buildInputs = [ torch ];
> +  # A cyclic dependency in: integrations/test_lightning.py
> +  doCheck = false;

Also no need to move this around, I think. Actually, having `doCheck = false` near `passthru.tests.check` is even convenient
