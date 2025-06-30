From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pakku: init at 1.2.1
Date: Mon, 30 Jun 2025 04:08:28 +0000
Message-ID: <421153.rc2174175297@nixpkgs.nixlore.dev>
In-Reply-To: <421153.patch.56457dba070b@nixpkgs.nixlore.dev>
References: <421153@nixpkgs.nixlore.dev> <421153.patch.56457dba070b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421153#discussion_r2174175297
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pakku/package.nix b/pkgs/by-name/pa/pakku/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  '';
> +
> +  postInstall = ''
> +    installShellCompletion --cmd pakku \
> +      --bash <($out/bin/pakku --generate-completion=bash) \
> +      --fish <($out/bin/pakku --generate-completion=fish) \
> +      --zsh <($out/bin/pakku --generate-completion=zsh)
> +  '';

```suggestion
  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
    let
      emulator = stdenv.hostPlatform.emulator buildPackages;
    in
    ''
      installShellCompletion --cmd pakku \
        --bash <(${emulator} $out/bin/pakku --generate-completion=bash) \
        --fish <(${emulator} $out/bin/pakku --generate-completion=fish) \
        --zsh <(${emulator} $out/bin/pakku --generate-completion=zsh)
    ''
  );
```
This can make it work when cross compiling (if possible).
