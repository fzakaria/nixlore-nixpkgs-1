From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scipoptsuite: init at 9.2.1
Date: Sat, 18 Jan 2025 07:48:01 +0000
Message-ID: <374527.rc1921002544@nixpkgs.nixlore.dev>
In-Reply-To: <374527.patch.4c84f4f3b455@nixpkgs.nixlore.dev>
References: <374527@nixpkgs.nixlore.dev> <374527.patch.4c84f4f3b455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374527#discussion_r1921002544
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scipopt-papilo/package.nix b/pkgs/by-name/sc/scipopt-papilo/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  ];
> +
> +  cmakeFlags = [
> +    "-D GMP=ON"
> +    "-D QUADMATH=ON"
> +    "-D TBB=ON"
> +    "-D TBB_DOWNLOAD=OFF"
> +    "-D SOPLEX=OFF"

```suggestion
    (lib.cmakeBool "GMP" true)
    (lib.cmakeBool "QUADMATH" true)
    (lib.cmakeBool "TBB" true)
    (lib.cmakeBool "TBB_DOWNLOAD" false)
    (lib.cmakeBool "SOPLEX" false)
```
