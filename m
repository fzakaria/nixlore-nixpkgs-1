From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle-dependency-tree-diff: init at 1.2.1
Date: Sun, 08 Jun 2025 19:52:29 +0000
Message-ID: <394440.rc2134811968@nixpkgs.nixlore.dev>
In-Reply-To: <394440.patch.562ce9384457@nixpkgs.nixlore.dev>
References: <394440@nixpkgs.nixlore.dev> <394440.patch.562ce9384457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394440#discussion_r2134811968
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gradle-dependency-tree-diff/package.nix b/pkgs/by-name/gr/gradle-dependency-tree-diff/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +      fromSource
> +      binaryBytecode
> +    ];
> +    license = lib.licenses.asl20;
> +    maintainers = [ lib.maintainers.progrm_jarvis ];
> +    inherit (jre_headless.meta) platforms;
> +    # Currently fails to build on Darwin due to `Could not connect to the Gradle daemon.` error.
> +    broken = stdenv.hostPlatform.isDarwin;

```suggestion
    badPlatforms = [
      # Currently fails to build on Darwin due to `Could not connect to the Gradle daemon.` error
      lib.systems.inspect.patterns.isDarwin
    ];
```
This gives a slightly clearer error message :)
