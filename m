From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.{gdsfactory,kfactory,klayout,rectangle-packer,rectpack,ruamel-yaml-string}: init
Date: Tue, 04 Mar 2025 14:07:45 +0000
Message-ID: <355506.rc1979530970@nixpkgs.nixlore.dev>
In-Reply-To: <355506.patch.60cde9e4b9f2@nixpkgs.nixlore.dev>
References: <355506@nixpkgs.nixlore.dev> <355506.patch.60cde9e4b9f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355506#discussion_r1979530970
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ruamel-yaml-string/default.nix b/pkgs/development/python-modules/ruamel-yaml-string/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    inherit version;
> +    pname = "ruamel.yaml.string";
> +    hash = "sha256-enrtzAVdRcAE04t1b1hHTr77EGhR9M5WzlhBVwl4Q1A=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  pythonImportsCheck = [ "ruamel.yaml.string" ];

```suggestion
  dependencies = [ ruamel-yaml ];
```
This fixes the build failure caused by pyproject = true
