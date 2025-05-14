From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Wed, 14 May 2025 01:34:15 +0000
Message-ID: <406825.rc2087879517@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2087856270@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2087856270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2087879517
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -36,9 +36,14 @@ let
>    supportedSystems = builtins.fromJSON (builtins.readFile ../supportedSystems.json);
>  
>    attrpathsSuperset =
> +    {
> +      # To match Hydra

Just for context: this default is just so that things like `eval.full` match Hydra, it's overridden during the actual release checks/eval CI.
