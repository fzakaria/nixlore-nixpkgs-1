From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.speechrecognition: add optional dependencies and devendor dependencies
Date: Mon, 26 Aug 2024 12:15:06 +0000
Message-ID: <334707.rc1731154231@nixpkgs.nixlore.dev>
In-Reply-To: <334707.patch.07544dd438da@nixpkgs.nixlore.dev>
References: <334707@nixpkgs.nixlore.dev> <334707.patch.07544dd438da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334707#discussion_r1731154231
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/speechrecognition/default.nix b/pkgs/development/python-modules/speechrecognition/default.nix
> @@ -39,26 +44,31 @@ buildPythonPackage rec {
> [...]
> +    whisper-api = [ openai ];
> +    whisper-local = [
> +      openai-whisper
> +      soundfile
> +    ];
> +  };
> +
> +  nativeCheckInputs = [ pytestCheckHook ] ++ lib.flatten (builtins.attrValues optional-dependencies);

I think we just want to list the optional dependencies for tests here only
