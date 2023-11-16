From: "aldoborrero" <aldoborrero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.llm: init at version 0.12
Date: Thu, 16 Nov 2023 14:14:51 +0000
Message-ID: <264835.rc1395758933@nixpkgs.nixlore.dev>
In-Reply-To: <264835.rc1395525201@nixpkgs.nixlore.dev>
References: <264835@nixpkgs.nixlore.dev> <264835.rc1395525201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264835#discussion_r1395758933
X-GitHub-Login: aldoborrero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +      setuptools
> +    ];
> +
> +    propagatedBuildInputs = with python3.pkgs; [
> +      click-default-group
> +      numpy
> +      openai
> +      pip

Pip at runtime was used mostly because there are two commands inside the cli (`install` and `uninstall`) that were calling `pip` to install external plugins.

On a second thought it doesn't make sense in the context of nix as any plugin will be installed using the provided `withPlugins` clause. So, I have introduced a patch that disables both commands and just print to the terminal instructions on how to proceed with `withPlugins`.
