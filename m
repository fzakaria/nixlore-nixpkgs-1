From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angular-language-server: init at 18.2.0
Date: Sat, 28 Sep 2024 22:47:33 +0000
Message-ID: <343326.rc1779812528@nixpkgs.nixlore.dev>
In-Reply-To: <343326.patch.c8f25c60d8f5@nixpkgs.nixlore.dev>
References: <343326@nixpkgs.nixlore.dev> <343326.patch.c8f25c60d8f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343326#discussion_r1779812528
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angular-language-server/package.nix b/pkgs/by-name/an/angular-language-server/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    tsc -b && yarn bazel build :npm
> +
> +    runHook postBuild
> +  '';

```suggestion
  yarnBuildScript = "compile";
```

https://github.com/angular/vscode-ng-language-service/blob/1e4c92c156c0f1cdd2c9510000a6f41f070dd123/package.json#L224C6-L224C13

Assuming this would work.
