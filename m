From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-export: init at 1.0.5
Date: Fri, 01 Aug 2025 23:08:05 +0000
Message-ID: <421159.rc2248993152@nixpkgs.nixlore.dev>
In-Reply-To: <421159.patch.4349f8ca760b@nixpkgs.nixlore.dev>
References: <421159@nixpkgs.nixlore.dev> <421159.patch.4349f8ca760b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421159#discussion_r2248993152
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-export/package.nix b/pkgs/by-name/pr/protonmail-export/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    fmt
> +    catch2
> +    cxxopts
> +  ];
> +

Have you tried adding
```nix
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgram = "${placeholder "out"}/bin/proton-mail-export-cli";
  versionCheckProgramArg = "--version";
  doInstallCheck = true;
```
