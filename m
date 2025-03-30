From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soarca: init at 1.1.0-beta-1-unstable-2024-12-19
Date: Sun, 30 Mar 2025 20:19:56 +0000
Message-ID: <367485.rc2020244065@nixpkgs.nixlore.dev>
In-Reply-To: <367485.patch.05ec7abf6fc9@nixpkgs.nixlore.dev>
References: <367485@nixpkgs.nixlore.dev> <367485.patch.05ec7abf6fc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367485#discussion_r2020244065
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/soarca/package.nix b/pkgs/by-name/so/soarca/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +        "TestTheHiveConnection"
> +        "TestTheHiveReporting"
> +      ];
> +    in
> +    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
> +
> +  passthru = {
> +    tests.soarca = nixosTests.soarca;

```suggestion
    tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
      soarca = nixosTests.soarca;
    };
```
This prevents OfBorg from attempting to run this for macOS
