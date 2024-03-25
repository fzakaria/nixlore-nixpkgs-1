From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dbf: fix build on Darwin
Date: Mon, 25 Mar 2024 20:59:21 +0000
Message-ID: <298070.rc1538233233@nixpkgs.nixlore.dev>
In-Reply-To: <298070.patch.4fdfab043877@nixpkgs.nixlore.dev>
References: <298070@nixpkgs.nixlore.dev> <298070.patch.4fdfab043877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298070#discussion_r1538233233
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbf/default.nix b/pkgs/development/python-modules/dbf/default.nix
> @@ -18,6 +18,8 @@ buildPythonPackage rec {
>      hash = "sha256-MFEi1U0RNvrfDtV4HpvPgKTCibAh76z7Gnmj32IubYw=";
>    };
>  
> +  patches = lib.optional python.stdenv.isDarwin ./darwin.patch;
> +
>    propagatedBuildInputs = [
>      aenum
>    ];

```diff  
  checkPhase = ''
+   runHook preCheck

    ${python.interpreter} -m dbf.test

+   runHook postCheck
  '';
```

Could you also add the missing checkPhase hooks, please :)
