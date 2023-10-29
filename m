From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] WIP: python3Packages.pytestCheckXfailHook: init
Date: Sun, 29 Oct 2023 16:37:20 +0000
Message-ID: <264175.rc1375470187@nixpkgs.nixlore.dev>
In-Reply-To: <264175.rc1375457445@nixpkgs.nixlore.dev>
References: <264175@nixpkgs.nixlore.dev> <264175.rc1375457445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264175#discussion_r1375470187
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gradio/client.nix b/pkgs/development/python-modules/gradio/client.nix
> @@ -86,10 +88,11 @@ buildPythonPackage rec {
>      gradio' # ensuring we don't propagate this intermediate build
>    ];
>  
> -  # Add a pytest hook skipping tests that access network, marking them as "Expected fail" (xfail).
> +  # A pytest hook which xfails FileNotFoundError.
> +  # Gradio devs often fail to upload test assets to pypi.

now that `buildNpmPackage` is a thing it may be possible, but better left to a separate PR :)
