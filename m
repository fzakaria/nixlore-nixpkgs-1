From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioopenssl: disable failing network tests
Date: Thu, 15 May 2025 21:09:50 +0000
Message-ID: <406044.rc2091964459@nixpkgs.nixlore.dev>
In-Reply-To: <406044.rc2091675554@nixpkgs.nixlore.dev>
References: <406044@nixpkgs.nixlore.dev> <406044.rc2091675554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406044#discussion_r2091964459
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioopenssl/default.nix b/pkgs/development/python-modules/aioopenssl/default.nix
> @@ -19,12 +26,23 @@ buildPythonPackage rec {
> [...]
>  
>    pythonImportsCheck = [ "aioopenssl" ];
>  
>    nativeCheckInputs = [ pytestCheckHook ];
>  
> +  # Additional tests fail in when built in the Darwin sandbox, but we're
> +  # matching Hydra's behavior here.
> +  disabledTests = lib.optionals stdenv.isDarwin [

*sigh* Sorry. I had bad advice earlier.
