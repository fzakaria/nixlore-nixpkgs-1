From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: init
Date: Mon, 17 Jun 2024 13:42:00 +0000
Message-ID: <320266.rc1642839090@nixpkgs.nixlore.dev>
In-Reply-To: <320266.rc1641911880@nixpkgs.nixlore.dev>
References: <320266@nixpkgs.nixlore.dev> <320266.rc1641911880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320266#discussion_r1642839090
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ftfy/default.nix b/pkgs/development/python-modules/ftfy/default.nix
> @@ -30,7 +31,10 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [ wcwidth ];
>  
> -  nativeCheckInputs = [ pytestCheckHook ];
> +  nativeCheckInputs = [
> +    versionInstallHook

> This should go in `nativeInstallCheckInputs`, which requires `doInstallCheck = true`

Yea you are sort of correct, but thinking about it the correct thing to do would be to rename the hook to `versionCheckHook`, because it is being run as part of the `distPhase`, and hence it has nothing to do with the `installCheckPhase`.
