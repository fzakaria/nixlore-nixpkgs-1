From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pytorch-pfn-extras: 0.7.6 -> 0.7.7
Date: Mon, 16 Sep 2024 09:41:15 +0000
Message-ID: <342135.rc1760831827@nixpkgs.nixlore.dev>
In-Reply-To: <342135.patch.5aed162d67bc@nixpkgs.nixlore.dev>
References: <342135@nixpkgs.nixlore.dev> <342135.patch.5aed162d67bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342135#discussion_r1760831827
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch-pfn-extras/default.nix b/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
> @@ -54,10 +52,24 @@ buildPythonPackage rec {
> [...]
>    pythonImportsCheck = [ "pytorch_pfn_extras" ];
> 
> +  disabledTests = [
> +    # AssertionError: assert 4 == 0
> +    # where 4 = <MagicMock id='140733587469184'>.call_count
> +    "test_lr_scheduler_wait_for_first_optimizer_step"
> +
> +    # torch.distributed is not available on darwin

Shouldn't this then be darwin specific?
