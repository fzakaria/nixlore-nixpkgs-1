From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: init
Date: Tue, 18 Jun 2024 06:39:15 +0000
Message-ID: <320266.rc1643903522@nixpkgs.nixlore.dev>
In-Reply-To: <320266.rc1641911880@nixpkgs.nixlore.dev>
References: <320266@nixpkgs.nixlore.dev> <320266.rc1641911880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320266#discussion_r1643903522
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

> > This should go in `nativeInstallCheckInputs`, which requires `doInstallCheck = true`
> 
> Yea you are sort of correct, but thinking about it the correct thing to do would be to rename the hook to `versionCheckHook`, because it is being run as part of the `distPhase`, and hence it has nothing to do with the `installCheckPhase`.

Hmm on a 2nd thought, using the `distPhase` for this hook is a bit wierd, and it is not enabled by default in `stdenv`, and enabling `doDist = true;` will make the build try to run `make dist` which is also inappropriate if the goal is to run this test. I switched to `preInstallCheckHooks` eventually.
