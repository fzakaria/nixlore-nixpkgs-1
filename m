From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sheep_net: init
Date: Tue, 15 Jul 2025 16:44:00 +0000
Message-ID: <423744.rc2208011725@nixpkgs.nixlore.dev>
In-Reply-To: <423744.patch.c58a266a1eaf@nixpkgs.nixlore.dev>
References: <423744@nixpkgs.nixlore.dev> <423744.patch.c58a266a1eaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423744#discussion_r2208011725
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sheep-net/default.nix b/pkgs/os-specific/linux/sheep-net/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/lib/modules/${kernel.modDirVersion}/drivers/net
> +    install -Dm444 sheep_net.ko $out/lib/modules/${kernel.modDirVersion}/drivers/net/sheep_net.ko
> +  '';
> +
> +  meta = with lib; {
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ matthewcroughan ];

```suggestion
    maintainers = with lib.maintainers; [ matthewcroughan ];
```
