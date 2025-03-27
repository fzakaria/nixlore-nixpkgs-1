From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lakectl: init at 1.53.0
Date: Thu, 27 Mar 2025 15:53:08 +0000
Message-ID: <393744.rc2016998945@nixpkgs.nixlore.dev>
In-Reply-To: <393744.rc2016764884@nixpkgs.nixlore.dev>
References: <393744@nixpkgs.nixlore.dev> <393744.rc2016764884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393744#discussion_r2016998945
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lakectl/package.nix b/pkgs/by-name/la/lakectl/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  versionCheckProgram = "${placeholder "out"}/bin/lakectl";
> +  versionCheckProgramArg = "--version";
> +
> +  # Set HOME to a temporary directory during install check or else the checkHook fails
> +  installCheckPhase = ''
> +    export HOME=$(mktemp -d)
> +  '';
> +

What happen is that in your `installCheckPhase`, you forgot to add `runHook preInstall` and `runHook postInstall`.
So the `versionCheckHook` doesn't even run, your `export HOME=$(mktemp -d)` does nothing here.

Unfortunately, there is no way to make `versionCheckHook` work in these cases.
Instead, you can add
```nix
tests.version = testers.testVersion { package = lakectl; };
```
to `passthru.
