From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.colbert-ai: fix import, mark as broken on darwin
Date: Mon, 24 Mar 2025 23:31:49 +0000
Message-ID: <392891.rc2011059275@nixpkgs.nixlore.dev>
In-Reply-To: <392891.patch.a1f1ad4c4f76@nixpkgs.nixlore.dev>
References: <392891@nixpkgs.nixlore.dev> <392891.patch.a1f1ad4c4f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392891#discussion_r2011059275
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colbert-ai/default.nix b/pkgs/development/python-modules/colbert-ai/default.nix
> @@ -65,5 +74,10 @@ buildPythonPackage rec {
>      maintainers = with lib.maintainers; [
>        bachp
>      ];
> +    badPlatforms = [
> +      # `import torch.distributed.tensor` fails on darwin:
> +      # ModuleNotFoundError: No module named 'torch._C._distributed_c10d'; 'torch._C' is not a packag
> +      lib.systems.inspect.patterns.isDarwin

This has been manifested in multiple packages, better find a root cause!
