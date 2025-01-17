From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uchmviewer: init at 8.4
Date: Fri, 17 Jan 2025 17:11:03 +0000
Message-ID: <372943.rc1920499015@nixpkgs.nixlore.dev>
In-Reply-To: <372943.patch.565893559c26@nixpkgs.nixlore.dev>
References: <372943@nixpkgs.nixlore.dev> <372943.patch.565893559c26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372943#discussion_r1920499015
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uc/uchmviewer/package.nix b/pkgs/by-name/uc/uchmviewer/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ];
> +
> +  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    mkdir -p $out/{Applications,bin}
> +    mv $out/uchmviewer.app $out/Applications
> +    ln -s $out/Applications/uchmviewer.app/Contents/MacOS/uchmviewer $out/bin/uchmviewer
> +  '';
> +

```suggestion
  '';

  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = [ "--version" ];
  doInstallCheck = true;
  
  passthru = {
    updateScript = gitUpdater { rev-prefix = "v"; };
  };
```
