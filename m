From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] choparp: init at 0-unstable-2021-04-23
Date: Mon, 11 Nov 2024 13:00:06 +0000
Message-ID: <346415.rc1836636788@nixpkgs.nixlore.dev>
In-Reply-To: <346415.patch.0f3a58d8b80f@nixpkgs.nixlore.dev>
References: <346415@nixpkgs.nixlore.dev> <346415.patch.0f3a58d8b80f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346415#discussion_r1836636788
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/choparp/package.nix b/pkgs/by-name/ch/choparp/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    mkdir -p $out/bin
> +    $CC -o $out/bin/choparp src/choparp.c -lpcap -L${lib.getLib libpcap}/lib -I${lib.getDev libpcap}/include
> +    installManPage src/choparp.8
> +
> +    runHook postBuild
> +  '';
> +
> +  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };

```suggestion
  '';

  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = [ "--version" ];
  doInstallCheck = true;

  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
```

Can you try adding this please ?
