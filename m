From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.equinusocio.vsc-material-theme: 33.8.0 -> 34.3.1
Date: Sat, 24 Feb 2024 21:19:33 +0000
Message-ID: <291021.rc1501699463@nixpkgs.nixlore.dev>
In-Reply-To: <291021.patch.a00e878cb349@nixpkgs.nixlore.dev>
References: <291021@nixpkgs.nixlore.dev> <291021.patch.a00e878cb349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291021#discussion_r1501699463
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/equinusocio.vsc-material-theme/default.nix b/pkgs/applications/editors/vscode/extensions/equinusocio.vsc-material-theme/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    version = "34.3.1";
> +    sha256 = "sha256-+a4AUwsrElT62XNvmuAC2iBfHfjNYY0bmAqzQvfwUYM=";
> +  };
> +
> +  # extensions wants to write at the /nix/store path, so we patch it to use the globalStorageUri instead.
> +  prePatch = ''
> +    substituteInPlace ./build/core/extension-manager.js \
> +      --replace "path_1.posix.join(extensionFolderUri.path, env_1.USER_CONFIG_FILE_NAME)" "path_1.posix.join(ExtensionContext.globalStorageUri.fsPath, env_1.USER_CONFIG_FILE_NAME)"

```suggestion
      --replace-fail "path_1.posix.join(extensionFolderUri.path, env_1.USER_CONFIG_FILE_NAME)" "path_1.posix.join(ExtensionContext.globalStorageUri.fsPath, env_1.USER_CONFIG_FILE_NAME)"
```
