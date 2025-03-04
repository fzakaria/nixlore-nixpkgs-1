From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ragenix: init at 0-unstable-2024-09-19
Date: Tue, 04 Mar 2025 10:28:35 +0000
Message-ID: <383042.rc1979117922@nixpkgs.nixlore.dev>
In-Reply-To: <383042.patch.c82c400647f7@nixpkgs.nixlore.dev>
References: <383042@nixpkgs.nixlore.dev> <383042.patch.c82c400647f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383042#discussion_r1979117922
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ragenix/package.nix b/pkgs/by-name/ra/ragenix/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    set +u # required due to `installShellCompletion`'s implementation
> +    installShellCompletion --bash "$(grep -oP 'RAGENIX_COMPLETIONS_BASH=\K.+' "$buildOut")"
> +    installShellCompletion --zsh  "$(grep -oP 'RAGENIX_COMPLETIONS_ZSH=\K.+'  "$buildOut")"
> +    installShellCompletion --fish "$(grep -oP 'RAGENIX_COMPLETIONS_FISH=\K.+' "$buildOut")"
> +
> +    installManPage docs/ragenix.1
> +  '';
> +

```suggestion
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = "--version";
  doInstallCheck = true;
  
  passthru = {
    updateScript = nix-update-script { };
  };
```
