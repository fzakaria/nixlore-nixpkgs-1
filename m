From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftformat: add linux plartform, 0.47.10 -> 0.54.3
Date: Sat, 31 Aug 2024 22:28:05 +0000
Message-ID: <338533.rc1739928360@nixpkgs.nixlore.dev>
In-Reply-To: <338533.patch.c8ea4284150b@nixpkgs.nixlore.dev>
References: <338533@nixpkgs.nixlore.dev> <338533.patch.c8ea4284150b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338533#discussion_r1739928360
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/swiftformat/default.nix b/pkgs/development/tools/swiftformat/default.nix
> @@ -1,45 +1,46 @@
> [...]
> -    (allow file-read* file-write* process-exec mach-lookup)
> -    ; block homebrew dependencies
> -    (deny file-read* file-write* process-exec mach-lookup (subpath "/usr/local") (with no-log))
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 ${srcName} $out/bin/swiftformat
> +    runHook postInstall
>    '';

```suggestion
  '';
  
  passthru.tests.version = testers.testVersion { package = swiftformat; };
```
