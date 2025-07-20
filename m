From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: init at 1.4.21
Date: Sun, 20 Jul 2025 16:39:51 +0000
Message-ID: <420888.rc2217882086@nixpkgs.nixlore.dev>
In-Reply-To: <420888.rc2217871816@nixpkgs.nixlore.dev>
References: <420888@nixpkgs.nixlore.dev> <420888.rc2217871816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420888#discussion_r2217882086
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/m1/m1n1/package.nix b/pkgs/by-name/m1/m1n1/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm644 udev/80-m1n1.rules -t $out/lib/udev/rules.d/
> +    install -Dm644 build/m1n1.{bin,macho} -t $out/lib/m1n1/
> +    install -Dm644 m1n1.conf.example -t $out/share/doc/m1n1/

Fedora's package sets it as documentation, so I thought to include it under `$out/share/doc/m1n1` as well.
