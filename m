From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqruff: init at 0.17.0
Date: Thu, 17 Oct 2024 12:28:01 +0000
Message-ID: <342435.rc1804692823@nixpkgs.nixlore.dev>
In-Reply-To: <342435.patch.139cb739fd98@nixpkgs.nixlore.dev>
References: <342435@nixpkgs.nixlore.dev> <342435.patch.139cb739fd98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342435#discussion_r1804692823
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqruff/package.nix b/pkgs/by-name/sq/sqruff/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +      'config.program.program = format!("../../target/{profile}/sqruff").into();' \
> +      'config.program.program = "../../target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/sqruff".into();'
> +  '';
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.version = testers.testVersion { package = sqruff; };
> +  };

```suggestion
  '';
  
  nativeCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = [ "--version" ];
  doInstallCheck = true;

  passthru = {
    updateScript = nix-update-script { };
  };
```

This is actually [the recommended method](https://nixos.org/manual/nixpkgs/unstable/#tester-testVersion).
