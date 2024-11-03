From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] earbuds: init at 0.1.9-unstable-2024-06-28
Date: Sun, 03 Nov 2024 21:16:19 +0000
Message-ID: <351860.rc1827067923@nixpkgs.nixlore.dev>
In-Reply-To: <351860.patch.54d6c4b15470@nixpkgs.nixlore.dev>
References: <351860@nixpkgs.nixlore.dev> <351860.patch.54d6c4b15470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351860#discussion_r1827067923
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/earbuds/package.nix b/pkgs/by-name/ea/earbuds/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    installShellCompletion --cmd earbuds \
> +      --bash <($out/bin/earbuds --generate bash) \
> +      --fish <($out/bin/earbuds --generate fish) \
> +      --zsh <($out/bin/earbuds --generate zsh)
> +  '';
> +
> +  meta = {

```suggestion
  '';

  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = [ "--version" ];
  doInstallCheck = true;
  
  passthru = {
    updateScript = nix-update-script { };
  };

  meta = {
```

Not blocking per say, but it would be better, especially as the package has no native tests.
