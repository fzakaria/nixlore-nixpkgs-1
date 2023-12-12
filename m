From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Tue, 12 Dec 2023 11:22:43 +0000
Message-ID: <263048.rc1423853160@nixpkgs.nixlore.dev>
In-Reply-To: <263048.patch.956abdcaeefa@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.patch.956abdcaeefa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1423853160
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mayavi/default.nix b/pkgs/development/python-modules/mayavi/default.nix
> @@ -18,8 +19,7 @@ buildPythonPackage rec {
>    pname = "mayavi";
>    version = "4.8.1";
>    format = "setuptools";
> -
> -  disabled = pythonOlder "3.8";
> +  disabled = pythonOlder "3.8" || pythonAtLeast "3.11";

The PR, nor the commit message, nor the nix file itself includes a comment explaining why is this disabled. Note also https://github.com/NixOS/nixpkgs/commit/f409f152d226d488c402a9668fdbe41d8a47f4af which perhaps was merged in parallel without you knowing. I also wonder how is this relevant to the PR :)
