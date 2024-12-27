From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Fri, 27 Dec 2024 07:31:16 +0000
Message-ID: <368404.rc1898326687@nixpkgs.nixlore.dev>
In-Reply-To: <368404.patch.d9a2008b64ac@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev> <368404.patch.d9a2008b64ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#discussion_r1898326687
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +
> +  NIX_LDFLAGS = [ "-lX11" ];
> +
> +  nativeInstallCheckInputs = [
> +      versionCheckHook
> +  ];
> +
> +  versionCheckProgramArg = [ "--version" ];

```suggestion
  nativeInstallCheckInputs = [
      versionCheckHook
  ];
  versionCheckProgramArg = [ "--version" ];
  doInstallCheck = true;
```
Are you sure that this is executed without enabling `doInstallCheck` ?
