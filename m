From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.planetary-computer: init at 1.0.0
Date: Thu, 27 Feb 2025 11:22:20 +0000
Message-ID: <383347.rc1973389198@nixpkgs.nixlore.dev>
In-Reply-To: <383347.patch.28e6f92d20a9@nixpkgs.nixlore.dev>
References: <383347@nixpkgs.nixlore.dev> <383347.patch.28e6f92d20a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383347#discussion_r1973389198
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/planetary-computer/default.nix b/pkgs/development/python-modules/planetary-computer/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +      azure-storage-blob
> +    ];
> +  };
> +
> +  pythonImportsCheck = [
> +    "planetary_computer"
> +  ];
> +

```suggestion

  nativeCheckInputs = [
    pytestCheckHook
    versionCheckHook
  ];
  versionCheckProgram = "${placeholder "out"}/bin/planetarycomputer";
  versionCheckProgramArg = [ "--version" ];

```
