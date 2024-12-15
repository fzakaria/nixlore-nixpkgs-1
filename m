From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] container-structure-test: 1.19.1 -> 1.19.3 and build from source
Date: Sun, 15 Dec 2024 18:30:34 +0000
Message-ID: <351265.rc1885800458@nixpkgs.nixlore.dev>
In-Reply-To: <351265.patch.3d9abebfc765@nixpkgs.nixlore.dev>
References: <351265@nixpkgs.nixlore.dev> <351265.patch.3d9abebfc765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351265#discussion_r1885800458
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/container-structure-test/package.nix b/pkgs/by-name/co/container-structure-test/package.nix
> @@ -1,49 +1,49 @@
> [...]
> -  installPhase = ''
> -    runHook preInstall
> -    install -Dm755 $src $out/bin/container-structure-test
> -    runHook postInstall
> +  nativeBuildInputs = [ installShellFiles ];
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    for shell in bash fish zsh; do
> +      $out/bin/${pname} completion $shell > executor.$shell

```suggestion
      $out/bin/container-structure-test completion $shell > executor.$shell
```
