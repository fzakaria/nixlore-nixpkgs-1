From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sheep_net: init
Date: Wed, 16 Jul 2025 11:15:20 +0000
Message-ID: <423744.rc2210047834@nixpkgs.nixlore.dev>
In-Reply-To: <423744.patch.c58a266a1eaf@nixpkgs.nixlore.dev>
References: <423744@nixpkgs.nixlore.dev> <423744.patch.c58a266a1eaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423744#discussion_r2210047834
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sheep-net/default.nix b/pkgs/os-specific/linux/sheep-net/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    runHook preInstall
> +    mkdir -p $out/lib/modules/${kernel.modDirVersion}/drivers/net
> +    install -Dm444 sheep_net.ko $out/lib/modules/${kernel.modDirVersion}/drivers/net/sheep_net.ko
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    license = lib.licenses.gpl2;

```suggestion
    license = lib.licenses.gpl2Only;
```
