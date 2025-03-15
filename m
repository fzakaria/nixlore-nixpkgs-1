From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scipoptsuite: init at 9.2.1
Date: Sat, 15 Mar 2025 10:45:33 +0000
Message-ID: <374527.rc1996758869@nixpkgs.nixlore.dev>
In-Reply-To: <374527.patch.4c84f4f3b455@nixpkgs.nixlore.dev>
References: <374527@nixpkgs.nixlore.dev> <374527.patch.4c84f4f3b455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374527#discussion_r1996758869
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scipopt-papilo/package.nix b/pkgs/by-name/sc/scipopt-papilo/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  cmakeFlags = [
> +    (lib.cmakeBool "GMP" true)
> +    (lib.cmakeBool "QUADMATH" true)
> +    (lib.cmakeBool "TBB" true)
> +    (lib.cmakeBool "TBB_DOWNLOAD" false)
> +    (lib.cmakeBool "SOPLEX" false)
> +  ];
> +

```suggestion
  doCheck = true;
```
This one also has a test suite we should run as part of the package.
