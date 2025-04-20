From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rq: fix failing tests
Date: Sun, 20 Apr 2025 01:47:12 +0000
Message-ID: <399071.rc2051614402@nixpkgs.nixlore.dev>
In-Reply-To: <399071.patch.7360962d5b93@nixpkgs.nixlore.dev>
References: <399071@nixpkgs.nixlore.dev> <399071.patch.7360962d5b93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399071#discussion_r2051614402
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rq/default.nix b/pkgs/development/python-modules/rq/default.nix
> @@ -46,6 +46,10 @@ buildPythonPackage rec {
>      sentry-sdk
>    ];
>  
> +  preCheck = ''
> +    PATH=$out/bin:$PATH

```suggestion
    export PATH=$out/bin:$PATH
```
