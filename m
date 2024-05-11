From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.diffusers: mark as broken on python 3.12
Date: Sat, 11 May 2024 01:58:38 +0000
Message-ID: <310570.rc1597329739@nixpkgs.nixlore.dev>
In-Reply-To: <310570.patch.8945221d700e@nixpkgs.nixlore.dev>
References: <310570@nixpkgs.nixlore.dev> <310570.patch.8945221d700e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310570#discussion_r1597329739
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diffusers/default.nix b/pkgs/development/python-modules/diffusers/default.nix
> @@ -152,5 +153,8 @@ buildPythonPackage rec {
>      changelog = "https://github.com/huggingface/diffusers/releases/tag/${src.rev}";
>      license = licenses.asl20;
>      maintainers = with maintainers; [ natsukium ];
> +    # No python 3.12 support. This should be fixed in the next release.
> +    # See https://github.com/huggingface/diffusers/issues/7809
> +    broken = pythonAtLeast "3.12";

I'd like to update `disabled` instead of `meta.broken`. Thanks.
`disabled = pythonOlder "3.8" || pythonAtLeast "3.12";`
