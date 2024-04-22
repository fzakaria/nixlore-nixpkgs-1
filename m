From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grist-core: init at 1.1.13
Date: Mon, 22 Apr 2024 12:23:02 +0000
Message-ID: <305019.rc1574664693@nixpkgs.nixlore.dev>
In-Reply-To: <305019.rc1574608069@nixpkgs.nixlore.dev>
References: <305019@nixpkgs.nixlore.dev> <305019.rc1574608069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305019#discussion_r1574664693
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grist-core/package.nix b/pkgs/by-name/gr/grist-core/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    cp -r . $out

grist needs node_modules to start. I tried to copy everything except node_modules, but when I started grist-core, it didn't find a module :/
