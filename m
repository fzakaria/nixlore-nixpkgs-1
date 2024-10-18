From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.netbox-bgp: init at 0.14.0
Date: Fri, 18 Oct 2024 23:08:37 +0000
Message-ID: <312861.rc1807084242@nixpkgs.nixlore.dev>
In-Reply-To: <312861.patch.7fe0d237bf9a@nixpkgs.nixlore.dev>
References: <312861@nixpkgs.nixlore.dev> <312861.patch.7fe0d237bf9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312861#discussion_r1807084242
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netbox-bgp/default.nix b/pkgs/development/python-modules/netbox-bgp/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    hash = "sha256-+F7Y+bmxVz/P1C8zG9Uev646zBKvlYOx/pENN1+4Dig=";
> +  };
> +
> +  nativeBuildInputs = [ pytestCheckHook ];
> +
> +  build-system = [ setuptools ];
> +
> +  checkInputs = [ netbox ];

now the build doesn't pass 😅 

```suggestion
  nativeCheckInputs = [ netbox pytestCheckHook ];

  preFixup = ''
    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
  '';

  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
```
