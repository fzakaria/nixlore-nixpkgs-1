From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Sun, 29 Jun 2025 14:51:05 +0000
Message-ID: <419604.rc2173785564@nixpkgs.nixlore.dev>
In-Reply-To: <419604.rc2168313904@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev> <419604.rc2168313904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#discussion_r2173785564
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -1,60 +1,72 @@
> [...]
> -    [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}$" ];
> +    install -Dm 755 ./opencode $out/bin/opencode
>  
> -  nativeCheckInputs = [
> -    versionCheckHook
> -  ];
> -  versionCheckProgramArg = "--version";
> -  doInstallCheck = true;

> They removed `--version`?

The `versionCheckHook` fails because `opencode` depends on environment variables. Following the recommendation in the Nixpkgs manual (https://nixos.org/manual/nixpkgs/stable/#versioncheckhook), I switched to using `testers.testVersion` instead.
