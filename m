From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar-lyric: init at 0.10.0
Date: Thu, 03 Jul 2025 21:48:03 +0000
Message-ID: <422096.rc2183798864@nixpkgs.nixlore.dev>
In-Reply-To: <422096.patch.9f0ba6c169f7@nixpkgs.nixlore.dev>
References: <422096@nixpkgs.nixlore.dev> <422096.patch.9f0ba6c169f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422096#discussion_r2183798864
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waybar-lyric/package.nix b/pkgs/by-name/wa/waybar-lyric/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-DBtSC+ePl6dvHqB10FyeojnYoT3mmsWAnbs/lZLibl8=";
> +
> +  # Disable tests
> +  # Tests fail with error "ERROR Failed to create cache directory", although program works as intended
> +  doCheck = false;
> +

I would highly recommend adding an updateScript.

This will be run periodically by the ryantm bot, and can also be run manually by you:

```sh
nix-shell ./maintainers/scripts/update.nix --argstr package waybar-lyric
```

or

```sh
nix-shell ./maintainers/scripts/update.nix --argstr maintainer vanadium5000
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates

---

It is also a good idea to add a `--version` check:


This validates the exe can actually run, and also validates that it prints the expected version.

https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook

---


```suggestion
  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgramArg = "--version";
  versionCheckKeepEnvironment = [ "XDG_CACHE_HOME" ];
  preInstallCheck = ''
    # ERROR Failed to find cache directory
    export XDG_CACHE_HOME=$(mktemp -d)
  '';
  
  passthru.updateScript = nix-update-script { };

```

(of course, you also need to add `versionCheckHook` as a package arg at the top of the file)
