From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpt4all-bindings: init at version 3.2.1
Date: Fri, 13 Sep 2024 08:43:34 +0000
Message-ID: <340717.rc1758450065@nixpkgs.nixlore.dev>
In-Reply-To: <340717.rc1758210407@nixpkgs.nixlore.dev>
References: <340717@nixpkgs.nixlore.dev> <340717.rc1758210407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340717#discussion_r1758450065
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpt4all-bindings/default.nix b/pkgs/development/python-modules/gpt4all-bindings/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  pythonOlder,
> +  setuptools,
> +  wheel,
> +  python,
> +  cuda ? false,
> +}:
> +let
> +  basepkg = if cuda then gpt4all-cuda else gpt4all;

I made the condition inside the `top-level/python-packages.nix` file as if I get the `gpt4all` package through the derivation arguments, it clashes with the python library I'm trying to build.
