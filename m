From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] needle: init at 0.24.0
Date: Thu, 06 Jun 2024 03:43:50 +0000
Message-ID: <317561.rc1628736740@nixpkgs.nixlore.dev>
In-Reply-To: <317561.patch.28fbc629907d@nixpkgs.nixlore.dev>
References: <317561@nixpkgs.nixlore.dev> <317561.patch.28fbc629907d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317561#discussion_r1628736740
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/needle/package.nix b/pkgs/by-name/ne/needle/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  configurePhase = generated.configure;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    binPath="$(swiftpmBinPath)"
> +    mkdir -p $out/bin
> +    cp $binPath/needle $out/bin/

We can replace this with a one liner
```suggestion
    install -Dm755 "$(swiftpmBinPath)"/needle $out/bin/needle
```
