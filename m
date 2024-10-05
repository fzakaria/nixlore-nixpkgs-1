From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angular-language-server: init at 18.2.0
Date: Sat, 05 Oct 2024 17:49:28 +0000
Message-ID: <343326.rc1788653153@nixpkgs.nixlore.dev>
In-Reply-To: <343326.rc1779812528@nixpkgs.nixlore.dev>
References: <343326@nixpkgs.nixlore.dev> <343326.rc1779812528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343326#discussion_r1788653153
X-GitHub-Login: dotlambda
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

That's because bazel isn't even run:
```
/nix/store/91d27rjqlhkzx7mhzxrir1jcr40nyc7p-stdenv-linux/setup: line 1709: tsc: command not found
```
