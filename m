From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ultraleap-hand-tracking: init
Date: Wed, 08 May 2024 17:46:59 +0000
Message-ID: <310138.rc1594412517@nixpkgs.nixlore.dev>
In-Reply-To: <310138.rc1594255856@nixpkgs.nixlore.dev>
References: <310138@nixpkgs.nixlore.dev> <310138.rc1594255856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310138#discussion_r1594412517
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ul/ultraleap-hand-tracking-service/package.nix b/pkgs/by-name/ul/ultraleap-hand-tracking-service/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    runHook preInstall
> +
> +    install -d $out/bin
> +    cp -Tr usr/bin $out/bin
> +
> +    install -d $out/lib
> +    cp -Tr lib $out/lib
> +    cp -r usr/lib/ultraleap-hand-tracking-service $out/lib

We don't need those libraries directly in `$out/lib` as we just patch the RPATH of the leap binaries to point to `$out/lib/ultraleap-hand-tracking-service` where all these libraries are present
