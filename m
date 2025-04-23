From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluxcd-operator: init at 0.19.0
Date: Wed, 23 Apr 2025 19:40:15 +0000
Message-ID: <401176.rc2056769594@nixpkgs.nixlore.dev>
In-Reply-To: <401176.patch.869aae7927e4@nixpkgs.nixlore.dev>
References: <401176@nixpkgs.nixlore.dev> <401176.patch.869aae7927e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401176#discussion_r2056769594
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluxcd-operator/package.nix b/pkgs/by-name/fl/fluxcd-operator/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  subPackages = [ "cmd/cli" ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    $out/bin/flux-operator --version | grep ${version} > /dev/null
> +  '';

```suggestion
  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgram = "${placeholder "out"}/bin/flux-operator";
  versionCheckProgramArg = "--version";
  doInstallCheck = true;
```
