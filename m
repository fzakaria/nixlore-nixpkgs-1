From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ofxtools: drop nose dependency
Date: Wed, 31 Jul 2024 18:33:33 +0000
Message-ID: <330866.rc1698943923@nixpkgs.nixlore.dev>
In-Reply-To: <330866.patch.f261d4c4f7c7@nixpkgs.nixlore.dev>
References: <330866@nixpkgs.nixlore.dev> <330866.patch.f261d4c4f7c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330866#discussion_r1698943923
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ofxtools/default.nix b/pkgs/development/python-modules/ofxtools/default.nix
> @@ -21,11 +21,11 @@ buildPythonPackage rec {
> [...]
> -  nativeCheckInputs = [ nose ];
> +  nativeCheckInputs = [ pytestCheckHook ];
>    # override $HOME directory:
>    #   error: [Errno 13] Permission denied: '/homeless-shelter'
>    checkPhase = ''
> -    HOME=$TMPDIR nosetests tests/*.py
> +    HOME=$TMPDIR pytest tests/*.py
>    '';

`preCheck` should suffice for this.
