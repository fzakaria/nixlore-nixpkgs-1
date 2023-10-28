From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linode-cli: 5.26.1 -> 5.45.0
Date: Sat, 28 Oct 2023 06:00:29 +0000
Message-ID: <263074.rc1375179725@nixpkgs.nixlore.dev>
In-Reply-To: <263074.patch.10add799d894@nixpkgs.nixlore.dev>
References: <263074@nixpkgs.nixlore.dev> <263074.patch.10add799d894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263074#discussion_r1375179725
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openapi3/default.nix b/pkgs/development/python-modules/openapi3/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-ohpJBXPYnKaa2ny+WFrbL8pJZCV/bzod9THxKBVFXSw=";
> +  };
> +
> +  nativeBuildInputs = [
> +    requests
> +    pyyaml
> +  ];

```suggestion
  ];
  
  nativeCheckinputs = [
    pytestCheckHook
  ];
  
  pythonImportsCheck = [
    "openapi3"
  ];
```
Could you please enable checkPhase?
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#testing-python-packages-testing-python-packages
