From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.canmatrix: 0.9.5 -> 1.0
Date: Wed, 30 Apr 2025 18:45:24 +0000
Message-ID: <270563.rc2069259873@nixpkgs.nixlore.dev>
In-Reply-To: <270563.patch.aab46215e835@nixpkgs.nixlore.dev>
References: <270563@nixpkgs.nixlore.dev> <270563.patch.aab46215e835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270563#discussion_r2069259873
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/canmatrix/default.nix b/pkgs/development/python-modules/canmatrix/default.nix
> @@ -1,65 +1,99 @@
> [...]
> -  nativeCheckInputs = [ pytestCheckHook ];
> -  # long_envvar_name_imports requires stable key value pair ordering
> -  pytestFlagsArray = [ "-s src/canmatrix" ];
> -  disabledTests = [ "long_envvar_name_imports" ];
> -  pythonImportsCheck = [ "canmatrix" ];
> +  pytestFlagsArray = [
> +    # long_envvar_name_imports requires stable key value pair ordering
> +    "-s src/canmatrix"

@fabaff Is this comment for `"-s"` or for `"src/canmatrix"`?

Sorry for bothering. I'm currently migrating `pytestFlagsArray` to `pytestFlags` and need to separate the two command-line arguments, hence the question.
