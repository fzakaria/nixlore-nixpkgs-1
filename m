From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpufetch: init at 0.25
Date: Sun, 29 Dec 2024 08:39:57 +0000
Message-ID: <366983.rc1899087602@nixpkgs.nixlore.dev>
In-Reply-To: <366983.patch.24543ec1cd46@nixpkgs.nixlore.dev>
References: <366983@nixpkgs.nixlore.dev> <366983.patch.24543ec1cd46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366983#discussion_r1899087602
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpufetch/package.nix b/pkgs/by-name/gp/gpufetch/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +    installManPage ${finalAttrs.src}/gpufetch.1
> +    install -Dm755 ./gpufetch $out/bin/gpufetch
> +
> +    runHook postInstall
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
    updateScript = gitUpdater { rev-prefix = "v"; };
  };

  meta = {
```
