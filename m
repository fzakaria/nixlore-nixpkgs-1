From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clouddrive2: init at 0.7.21
Date: Sat, 26 Oct 2024 21:32:00 +0000
Message-ID: <349204.rc1817932912@nixpkgs.nixlore.dev>
In-Reply-To: <349204.patch.adef663e98d5@nixpkgs.nixlore.dev>
References: <349204@nixpkgs.nixlore.dev> <349204.patch.adef663e98d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349204#discussion_r1817932912
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clouddrive2/package.nix b/pkgs/by-name/cl/clouddrive2/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    cp -r wwwroot "$out/opt/clouddrive2/wwwroot"
> +    cp -r clouddrive "$out/opt/clouddrive2/clouddrive"
> +    makeWrapper $out/opt/clouddrive2/clouddrive $out/bin/clouddrive
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = ./update.sh;

```suggestion
  '';
  
  nativeInstallCheckPhaseInputs = [
    versionCheckHook
  ];
  checkVersionProgramArg = [ "--version" ];
  doInstallCheck = true;

  passthru.updateScript = ./update.sh;
```

Can you check if this works please ?
