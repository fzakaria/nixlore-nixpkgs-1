From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxmlxx3: 3.0.1 -> 3.2.5
Date: Wed, 16 Apr 2025 14:28:12 +0000
Message-ID: <354190.rc2047066754@nixpkgs.nixlore.dev>
In-Reply-To: <354190.patch.dfbb8d8b83fc@nixpkgs.nixlore.dev>
References: <354190@nixpkgs.nixlore.dev> <354190.patch.dfbb8d8b83fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354190#discussion_r2047066754
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxmlxx/v3.nix b/pkgs/development/libraries/libxmlxx/v3.nix
> @@ -7,36 +7,85 @@
> [...]
> +    (mkMesonFlag "build-manual" withManual)
> +    (mkMesonFlag "build-pdf" withPDF)
> +    (mkMesonFlag "build-examples" withExamples)
> +    (mkMesonFlag "build-tests" doCheck)
> +  ];
> +
> +  preBuild = lib.strings.optionalString withDocumentation ''
> +    ${doxygen}/bin/doxygen -u docs/reference/Doxyfile

```suggestion
    doxygen -u docs/reference/Doxyfile
```
