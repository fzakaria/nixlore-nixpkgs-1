From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfn-changeset-viewer: init at 0.1.0
Date: Thu, 19 Jun 2025 19:45:55 +0000
Message-ID: <410231.rc2157579749@nixpkgs.nixlore.dev>
In-Reply-To: <410231.patch.d226c3fe88ac@nixpkgs.nixlore.dev>
References: <410231@nixpkgs.nixlore.dev> <410231.patch.d226c3fe88ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410231#discussion_r2157579749
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfn-changeset-viewer/package.nix b/pkgs/by-name/cf/cfn-changeset-viewer/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = "cfn-changeset-viewer";
> +    tag = "${version}";
> +    hash = "sha256-ONgjU07wyC1NoNtTsQO5LbVQiC8gsHqsyYv3Upc0hWQ=";
> +  };
> +
> +  npmDepsHash = "sha256-ICaGtofENMaAjk/KGRn8RgpMAICSttx4AIcbi1HsW8Q=";
> +
> +  dontNpmBuild = true;

```suggestion
  dontNpmBuild = true;
  
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = "--version";
  doInstallCheck = true;

```
