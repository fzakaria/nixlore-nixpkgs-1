From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: init
Date: Sun, 16 Jun 2024 16:07:38 +0000
Message-ID: <320266.rc1641911880@nixpkgs.nixlore.dev>
In-Reply-To: <320266.patch.b353c6d82ab9@nixpkgs.nixlore.dev>
References: <320266@nixpkgs.nixlore.dev> <320266.patch.b353c6d82ab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320266#discussion_r1641911880
X-GitHub-Login: pbsds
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

This should go in `nativeInstallCheckInputs`, which requires `doInstallCheck = true`
