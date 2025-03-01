From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fleetctl: init at 4.64.1
Date: Sat, 01 Mar 2025 19:38:29 +0000
Message-ID: <385845.rc1976479843@nixpkgs.nixlore.dev>
In-Reply-To: <385845.patch.6d116c0603cc@nixpkgs.nixlore.dev>
References: <385845@nixpkgs.nixlore.dev> <385845.patch.6d116c0603cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385845#discussion_r1976479843
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fleetctl/package.nix b/pkgs/by-name/fl/fleetctl/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +
> +  preCheck = ''
> +    # Workaround tests attempting to write in /homeless-shelter/.fleet/config
> +    export HOME="$(mktemp -d)"
> +  '';
> +
> +  passthru.tests.version = testers.testVersion { package = fleetctl; };

```suggestion
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = [ "--version" ];
  doInstallCheck = true;
```
instead
