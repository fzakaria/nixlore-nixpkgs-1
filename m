From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages: Add OpenStack Octavia client and Neutron bindings
Date: Fri, 19 Jul 2024 15:58:09 +0000
Message-ID: <322593.rc1684578818@nixpkgs.nixlore.dev>
In-Reply-To: <322593.patch.3730b2575bc3@nixpkgs.nixlore.dev>
References: <322593@nixpkgs.nixlore.dev> <322593.patch.3730b2575bc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322593#discussion_r1684578818
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-octaviaclient/default.nix b/pkgs/development/python-modules/python-octaviaclient/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    sphinxcontrib-apidoc
> +  ];
> +
> +  propagatedBuildInputs = [
> +    osc-lib
> +    pbr
> +    openstackclient
> +  ];

```suggestion
  nativeBuildInputs = [
    installShellFiles
    openstackdocstheme
    sphinx
    sphinxcontrib-apidoc
  ];
  
  build-system = [
    setuptools
  ];

  dependencies = [
    osc-lib
    pbr
    openstackclient
  ];
```
