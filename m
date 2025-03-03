From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightningstream: init at 0.4.3
Date: Mon, 03 Mar 2025 13:24:47 +0000
Message-ID: <385065.rc1977513472@nixpkgs.nixlore.dev>
In-Reply-To: <385065.patch.6e23095df793@nixpkgs.nixlore.dev>
References: <385065@nixpkgs.nixlore.dev> <385065.patch.6e23095df793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385065#discussion_r1977513472
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightningstream/package.nix b/pkgs/by-name/li/lightningstream/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +    installShellCompletion \
> +      --cmd lightningstream \
> +      --bash <($out/bin/lightningstream completion bash) \
> +      --fish <($out/bin/lightningstream completion fish) \
> +      --zsh <($out/bin/lightningstream completion zsh)
> +  '';
> +

```suggestion

  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = [ "--version" ];
  doInstallCheck = true;

```
