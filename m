From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Sops + age plugin wrapper
Date: Tue, 01 Apr 2025 14:31:23 +0000
Message-ID: <395189.rc2022986728@nixpkgs.nixlore.dev>
In-Reply-To: <395189.patch.5d9c67a8f791@nixpkgs.nixlore.dev>
References: <395189@nixpkgs.nixlore.dev> <395189.patch.5d9c67a8f791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395189#discussion_r2022986728
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sops/package.nix b/pkgs/by-name/so/sops/package.nix
> @@ -28,19 +32,34 @@ buildGoModule rec {
> [...]
>    nativeInstallCheckInputs = [ versionCheckHook ];
>    versionCheckProgramArg = "--version";
>    doInstallCheck = true;
>  
>    passthru.updateScript = nix-update-script { };
>  
> +  # wrap sops with age and the listed plugins
> +  passthru.withAgePlugins =

I think this could become:

```
  passthru.withAgePlugins = runCommand "sops-${sops.version}-with-plugins" { nativeBuildInputs = [ makeWrapper ]; } ''
    makeWrapper ${lib.getBin sops}/bin/sops $out/bin/sops ...
  '';
```
