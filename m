From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crystalline: 0.15.0 -> 0.17.1 with added updateScript
Date: Tue, 26 Aug 2025 06:02:55 +0000
Message-ID: <400558.rc2299872794@nixpkgs.nixlore.dev>
In-Reply-To: <400558.patch.3c3ff53fbcd7@nixpkgs.nixlore.dev>
References: <400558@nixpkgs.nixlore.dev> <400558.patch.3c3ff53fbcd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400558#discussion_r2299872794
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/crystalline/default.nix b/pkgs/development/tools/language-servers/crystalline/default.nix
> @@ -47,6 +56,35 @@ crystal.buildCrystalPackage {
> [...]
> +        supportedFeatures = [ "silent" ];
> +      }
> +    ];
> +    shardLock = runCommand "shard.lock" { inherit src; } ''
> +      cp $src/shard.lock $out
> +    '';
> +
> +    # Since doInstallCheck causes another test error, versionCheckHook is avoided.

When enabled `doInstallCheck`, it caused following error

```
stdenv-linux/setup: line 1763
"unary operator expected"
```

It seems like a same error of https://github.com/NixOS/nixpkgs/pull/242681#discussion_r1261605348
