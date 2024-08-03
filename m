From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gk-cli: init at 2.1.1
Date: Sat, 03 Aug 2024 07:04:58 +0000
Message-ID: <331862.rc1702565645@nixpkgs.nixlore.dev>
In-Reply-To: <331862.rc1702393128@nixpkgs.nixlore.dev>
References: <331862@nixpkgs.nixlore.dev> <331862.rc1702393128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331862#discussion_r1702565645
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gk/gk-cli/package.nix b/pkgs/by-name/gk/gk-cli/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  nativeBuildInputs = [
> +    installShellFiles
> +    makeWrapper
> +  ];
> +
> +  postInstall = ''
> +    mkdir --parents $out/bin/
> +    install ./gk $out/bin/

Apologies my suggestion was incomplete; the `install` commands also the `-t` option for `-D` to work properly it seems.

Here's how I'd write the `installPhase` for this package:

```nix
  installPhase = ''
    runHook preInstall

    install -Dm555 gk -t $out/bin/

    installShellCompletion --bash ./**/gk.bash
    installShellCompletion --fish ./**/gk.fish
    installShellCompletion --zsh ./**/_gk

    runHook postInstall
  '';
```
