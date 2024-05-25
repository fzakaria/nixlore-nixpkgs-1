From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: add sanity check to prevent missing regressions
Date: Sat, 25 May 2024 15:07:51 +0000
Message-ID: <314617.rc1614723616@nixpkgs.nixlore.dev>
In-Reply-To: <314617.rc1614716065@nixpkgs.nixlore.dev>
References: <314617@nixpkgs.nixlore.dev> <314617.rc1614716065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314617#discussion_r1614723616
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
> @@ -70,14 +67,19 @@ python3Packages.buildPythonApplication rec {
>      "uv"
>    ];
>  
> +  doInstallCheck = true;
> +  installCheckPhase = ''

```nix
passthru.tests.version = testers.testVersion { package = uv; };
```

That should be enough
