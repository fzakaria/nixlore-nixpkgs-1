From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghost-cli: init at 1.26.1
Date: Mon, 30 Dec 2024 08:27:28 +0000
Message-ID: <366378.rc1899363838@nixpkgs.nixlore.dev>
In-Reply-To: <366378.patch.bdffc59fe2eb@nixpkgs.nixlore.dev>
References: <366378@nixpkgs.nixlore.dev> <366378.patch.bdffc59fe2eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366378#discussion_r1899363838
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghost-cli/package.nix b/pkgs/by-name/gh/ghost-cli/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    yarnConfigHook
> +    yarnInstallHook
> +  ];
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +  versionCheckProgram = ''${placeholder "out"}/bin/ghost'';
> +
> +  meta = {

```suggestion
  versionCheckProgram = ''${placeholder "out"}/bin/ghost'';

  passthru = {
    updateScript = nix-update-script { };
  };

  meta = {
```
