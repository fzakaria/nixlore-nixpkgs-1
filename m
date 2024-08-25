From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffsitter: add updateScript and versionCheckHook
Date: Sun, 25 Aug 2024 19:08:32 +0000
Message-ID: <336957.rc1730414246@nixpkgs.nixlore.dev>
In-Reply-To: <336957.patch.048c4cc3e0a6@nixpkgs.nixlore.dev>
References: <336957@nixpkgs.nixlore.dev> <336957.patch.048c4cc3e0a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336957#discussion_r1730414246
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/diffsitter/default.nix b/pkgs/tools/text/diffsitter/default.nix
> @@ -71,6 +74,15 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
> +  passthru = {
> +    updateScript = gitUpdater { rev-prefix = "v"; };
> +    tests = {
> +      diffsitter-version = testers.testVersion {
> +        package = diffsitter;
> +      };
> +    };

Can we use [versionCheckHook](https://github.com/NixOS/nixpkgs/pull/320266) instead?
