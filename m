From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-tibber-exporter: init at 3.10.0
Date: Fri, 28 Mar 2025 07:24:13 +0000
Message-ID: <393912.rc2018053154@nixpkgs.nixlore.dev>
In-Reply-To: <393912.patch.d9ef5c53e38b@nixpkgs.nixlore.dev>
References: <393912@nixpkgs.nixlore.dev> <393912.patch.d9ef5c53e38b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393912#discussion_r2018053154
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-tibber-exporter/package.nix b/pkgs/by-name/pr/prometheus-tibber-exporter/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;
> +  versionCheckProgram = "${placeholder "out"}/bin/tibber-exporter";
> +  versionCheckProgramArg = [ "--version" ];

```suggestion
  versionCheckProgramArg = "--version";
```
