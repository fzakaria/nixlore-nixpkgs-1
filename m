From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bark: unstable-2023-08-22 -> 0.6.0
Date: Mon, 17 Mar 2025 11:17:36 +0000
Message-ID: <339928.rc1998518099@nixpkgs.nixlore.dev>
In-Reply-To: <339928.patch.2f56ed096bf6@nixpkgs.nixlore.dev>
References: <339928@nixpkgs.nixlore.dev> <339928.patch.2f56ed096bf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339928#discussion_r1998518099
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bark/package.nix b/pkgs/by-name/ba/bark/package.nix
> @@ -1,23 +1,54 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ];
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];

```suggestion
  ];
  versionCheckProgramArg = "--version";
```
nit. Otherwise, `versionCheckHook` runs `--help` first.
