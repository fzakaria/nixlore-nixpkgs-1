From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spox: init at 0.10.2
Date: Thu, 29 Feb 2024 09:36:20 +0000
Message-ID: <289864.rc1507281516@nixpkgs.nixlore.dev>
In-Reply-To: <289864.patch.e49ff5b782c9@nixpkgs.nixlore.dev>
References: <289864@nixpkgs.nixlore.dev> <289864.patch.e49ff5b782c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289864#discussion_r1507281516
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spox/default.nix b/pkgs/development/python-modules/spox/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    onnx
> +    packaging
> +  ];
> +
> +  nativeCheckInputs = with python3Packages; [
> +    pytestCheckHook
> +    onnxruntime
> +  ];

```suggestion
  nativeBuildInputs = [
    setuptools-scm
  ];

  propagatedBuildInputs = [
    numpy
    onnx
    packaging
  ];

  nativeCheckInputs = [
    pytestCheckHook
    onnxruntime
  ];
```
