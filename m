From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.spsdk: 2.2.1 -> 2.4.0
Date: Wed, 27 Nov 2024 15:49:51 +0000
Message-ID: <359513.rc1860900919@nixpkgs.nixlore.dev>
In-Reply-To: <359513.patch.726322087086@nixpkgs.nixlore.dev>
References: <359513@nixpkgs.nixlore.dev> <359513.patch.726322087086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359513#discussion_r1860900919
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spsdk/default.nix b/pkgs/development/python-modules/spsdk/default.nix
> @@ -85,23 +108,32 @@ buildPythonPackage rec {
> [...]
> +    # Missing rotk private key
> +    "test_general_notebooks"
> +  ];
>  
> -  meta = with lib; {
> -    changelog = "https://github.com/nxp-mcuxpresso/spsdk/blob/${src.rev}/docs/release_notes.rst";
> +  meta = {
> +    changelog = "https://github.com/nxp-mcuxpresso/spsdk/blob/${lib.removePrefix "refs/tags/" src.rev}/docs/release_notes.rst";

```suggestion
    changelog = "https://github.com/nxp-mcuxpresso/spsdk/blob/v${version}/docs/release_notes.rst";
```
