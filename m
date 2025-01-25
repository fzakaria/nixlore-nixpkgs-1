From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bento: init at 1.4.1
Date: Sat, 25 Jan 2025 22:12:15 +0000
Message-ID: <376799.rc1929617823@nixpkgs.nixlore.dev>
In-Reply-To: <376799.patch.d0d0c1a2ed4a@nixpkgs.nixlore.dev>
References: <376799@nixpkgs.nixlore.dev> <376799.patch.d0d0c1a2ed4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376799#discussion_r1929617823
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bento/package.nix b/pkgs/by-name/be/bento/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  passthru.tests.version = testers.testVersion {
> +    package = bento;
> +    command = "bento --version";
> +    version = ''
> +      Version:
> +      Date:
> +    '';
> +  };

```suggestion
  ldflags = [
    "-s"
    "-w"
    "-X github.com/warpstreamlabs/bento/internal/cli.Version=${version}"
    "-X main.Version=${version}"
  ];

  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgramArg = "--version";
  doInstallCheck = true;
```
