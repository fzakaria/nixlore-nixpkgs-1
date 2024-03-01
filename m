From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undbx: init at 0.22-unstable-2019-02-11
Date: Fri, 01 Mar 2024 05:16:19 +0000
Message-ID: <291663.rc1508493543@nixpkgs.nixlore.dev>
In-Reply-To: <291663.rc1507518730@nixpkgs.nixlore.dev>
References: <291663@nixpkgs.nixlore.dev> <291663.rc1507518730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291663#discussion_r1508493543
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/undbx/package.nix b/pkgs/by-name/un/undbx/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    hash = "sha256-leregcv3dv/D3WvFkYyjQePdKi4BgE0aj5PY6JiSKl8=";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  makeFlags = [
> +    "CC=cc"
> +  ];

as [Lurkki14](https://github.com/Lurkki14) said, this is unnecessary. the darwin build is failing for different reasons.
 > dbxread.c:178:9: error: variable 'n' set but not used [-Werror,-Wunused-but-set-variable]
    int n;
        ^
dbxread.c:571:31: error: operator '?:' has lower precedence than '+'; '+' will be evaluated first [-Werror,-Wparentheses]
        for (k1 = i + (i < k2)? 1:0;  k0 < k2;  k1 = (k0 + k2) / 2) {
                  ~~~~~~~~~~~~^

this is due to differences in warings between clang and gcc. can reproduce on linux by:
```console
nix-build -A pkgsLLVM.undbx
```
looking at the code it is unclear if `k1 = i + (i < k2)? 1:0` results in a bug or not.
