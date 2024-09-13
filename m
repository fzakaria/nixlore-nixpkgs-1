From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mamba-ssm: init at 2.2.2
Date: Fri, 13 Sep 2024 14:16:07 +0000
Message-ID: <341195.rc1758955485@nixpkgs.nixlore.dev>
In-Reply-To: <341195.rc1757999086@nixpkgs.nixlore.dev>
References: <341195@nixpkgs.nixlore.dev> <341195.rc1757999086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341195#discussion_r1758955485
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/causal-conv1d/default.nix b/pkgs/development/python-modules/causal-conv1d/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  );
> +
> +  dependencies = [
> +    torch
> +  ];
> +
> +  pythonImportsCheck = [ "causal_conv1d" ];
> +

the most common use case would be to build this with CUDA, I know there has been work done to enable gpu tests but I'm not sure how to do it. As mentioned in the PR description I haven't tested on cpu or with rocm, I would rather mark broken if the user doesn't have cuda enabled.
