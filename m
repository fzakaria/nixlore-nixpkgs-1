From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Fri, 10 Nov 2023 13:41:31 +0000
Message-ID: <263048.rc1389411533@nixpkgs.nixlore.dev>
In-Reply-To: <263048.rc1389372340@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.rc1389372340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1389411533
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchmetrics/default.nix b/pkgs/development/python-modules/torchmetrics/default.nix
> @@ -22,10 +24,12 @@ let
>  in
>  buildPythonPackage {
>    inherit pname version;
> +  pyproject = true;
>  
> +  # The repo was moved from PyTorchLightning/metrics to Lightning-AI/torchmetrics

This is really more helpful as a transient argument in the commit message. I'd expect the commit message to answer the "Why?" bits.
