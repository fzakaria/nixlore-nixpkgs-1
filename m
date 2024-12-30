From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sscg: init at 3.0.5
Date: Mon, 30 Dec 2024 08:09:51 +0000
Message-ID: <357346.rc1899355171@nixpkgs.nixlore.dev>
In-Reply-To: <357346.patch.2d0e1a2daa10@nixpkgs.nixlore.dev>
References: <357346@nixpkgs.nixlore.dev> <357346.patch.2d0e1a2daa10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357346#discussion_r1899355171
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sscg/package.nix b/pkgs/by-name/ss/sscg/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    openssl
> +    ding-libs
> +    talloc
> +    popt
> +    help2man
> +  ];
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "sscg-"; };

```suggestion
  ];

  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = [ "--version" ];
  doInstallCheck = true;

  passthru.updateScript = gitUpdater { rev-prefix = "sscg-"; };
```
Can you try that please ?
