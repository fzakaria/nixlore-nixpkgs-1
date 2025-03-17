From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llm-ollama: 0.8.2 -> 0.9.1
Date: Mon, 17 Mar 2025 17:28:42 +0000
Message-ID: <387600.rc1999297653@nixpkgs.nixlore.dev>
In-Reply-To: <387600.patch.2b77c05accc2@nixpkgs.nixlore.dev>
References: <387600@nixpkgs.nixlore.dev> <387600.patch.2b77c05accc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387600#discussion_r1999297653
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm-ollama/default.nix b/pkgs/development/python-modules/llm-ollama/default.nix
> @@ -41,16 +42,13 @@ buildPythonPackage rec {
>      pydantic
>    ];
>  
> +  preCheck = ''
> +    export HOME="$(mktemp -d)"
> +  '';
> +

```suggestion
```
Add `writableTmpDirAsHomeHook` to `nativeCheckInputs` instead.
