From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simp_le: 0.17.0 -> 0.20.0
Date: Wed, 22 Nov 2023 22:40:34 +0000
Message-ID: <266533.rc1402773365@nixpkgs.nixlore.dev>
In-Reply-To: <266533.rc1402105778@nixpkgs.nixlore.dev>
References: <266533@nixpkgs.nixlore.dev> <266533.rc1402105778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266533#discussion_r1402773365
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/simp_le/default.nix b/pkgs/tools/admin/simp_le/default.nix
> @@ -17,10 +18,13 @@ python3Packages.buildPythonApplication rec {
> [...]
> +    runHook preCheck
>      $out/bin/simp_le --test
> +    runHook postCheck
>    '';
>  
> -  propagatedBuildInputs = with python3Packages; [ acme setuptools-scm josepy idna ];
> +
> +  propagatedBuildInputs = with python3Packages; [ acme setuptools-scm josepy idna setuptools ];

well your doubt may be missguided:
setuptools in nativeinputs:
```
~/nixpkgs result/bin/simp_le 
Traceback (most recent call last):
  File "/nix/store/3lqjn67l5ncfp0a96rgc0qfgi21sjvb2-simp_le-client-0.20.0/bin/.simp_le-wrapped", line 6, in <module>
    from simp_le import main
  File "/nix/store/3lqjn67l5ncfp0a96rgc0qfgi21sjvb2-simp_le-client-0.20.0/lib/python3.11/site-packages/simp_le.py", line 41, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```
i will check again in upstream what is actually required, it looks like mock is also a runtime dependency ( https://github.com/zenhack/simp_le/blob/master/simp_le.py#L50 ).
