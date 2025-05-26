From: "DashieTM" <DashieTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript-go: init at 0-unstable-2025-05-23
Date: Mon, 26 May 2025 19:18:06 +0000
Message-ID: <410902.rc2107780672@nixpkgs.nixlore.dev>
In-Reply-To: <410902.patch.597012fb7006@nixpkgs.nixlore.dev>
References: <410902@nixpkgs.nixlore.dev> <410902.patch.597012fb7006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410902#discussion_r2107780672
X-GitHub-Login: DashieTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typescript-go/package.nix b/pkgs/by-name/ty/typescript-go/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    "cmd/tsgo"
> +  ];
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +
> +    version="$("$out/bin/tsgo" --version)"

While this also tests the same thing, you could move this to a test instead for separate CI -> passthru.tests.version

(ignore if I got this wrong and it tests it the exact same way)
```nix
    tests.version = testers.testVersion { 
        package = typescript-go;
        version = "Version 7.0.0-dev";
    };
```
