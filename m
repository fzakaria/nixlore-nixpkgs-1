From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crusader: init at 0.3.2
Date: Mon, 20 Jan 2025 09:16:00 +0000
Message-ID: <374879.rc1922051102@nixpkgs.nixlore.dev>
In-Reply-To: <374879.patch.c39acbfabae2@nixpkgs.nixlore.dev>
References: <374879@nixpkgs.nixlore.dev> <374879.patch.c39acbfabae2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374879#discussion_r1922051102
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crusader/package.nix b/pkgs/by-name/cr/crusader/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    ];
> +
> +  # required for crusader-gui
> +  runtimeDependencies = [
> +    libGL
> +    libxkbcommon
> +  ];
> +

```suggestion
  ];

  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = [ "--version" ];
  doInstallCheck = true;
```
