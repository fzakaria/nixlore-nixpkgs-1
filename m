From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: init at 1.4.21
Date: Sun, 20 Jul 2025 16:00:44 +0000
Message-ID: <420888.rc2217871118@nixpkgs.nixlore.dev>
In-Reply-To: <420888.patch.7dee852c0058@nixpkgs.nixlore.dev>
References: <420888@nixpkgs.nixlore.dev> <420888.patch.7dee852c0058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420888#discussion_r2217871118
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/m1/m1n1/package.nix b/pkgs/by-name/m1/m1n1/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm644 udev/80-m1n1.rules -t $out/lib/udev/rules.d/
> +    install -Dm644 build/m1n1.{bin,macho} -t $out/lib/m1n1/

The `.macho` is only used for development and updates of the entombed-by-apple-stuff m1n1, which I don't think can be set up from Linux yet, so it is unlikely to be useful at this point.

I also don't understand the different destination path, it seems to break compatibility with `nixos-apple-silicon` for negligible benefit. It wouldn't be hard to address but it's a speed bump.
