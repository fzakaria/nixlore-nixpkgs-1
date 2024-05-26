From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] koboldcpp: init at 1.66
Date: Sun, 26 May 2024 18:42:49 +0000
Message-ID: <314450.rc1615308170@nixpkgs.nixlore.dev>
In-Reply-To: <314450.patch.55291de14661@nixpkgs.nixlore.dev>
References: <314450@nixpkgs.nixlore.dev> <314450.patch.55291de14661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314450#discussion_r1615308170
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +    customtkinter
> +    packaging
> +    tk
> +  ];
> +
> +  cudaBuildInputs = with cudaPackages; [
> +      libcublas
> +  ];

```suggestion
  pythonInputs = builtins.attrValues { inherit (python311Packages) tkinter customtkinter packaging; };

  cudaBuildInputs = builtins.attrValues { inherit (cudaPackages) cudaPackages libcublas; };
```

https://nix.dev/guides/best-practices#with-scopes

There is no `python311Packages.tk`?
