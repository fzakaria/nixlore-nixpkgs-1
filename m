From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slweb: 0.9.0 -> 0.10.1
Date: Thu, 03 Oct 2024 12:11:52 +0000
Message-ID: <346125.rc1786113192@nixpkgs.nixlore.dev>
In-Reply-To: <346125.rc1786104752@nixpkgs.nixlore.dev>
References: <346125@nixpkgs.nixlore.dev> <346125.rc1786104752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346125#discussion_r1786113192
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slweb/package.nix b/pkgs/by-name/sl/slweb/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    substituteInPlace config.mk \
> +      --replace-fail "/usr/local" "$out"
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    make slweb

Actually the issue was `enableParallelBuilding` which has been introduced in this derivation when using the previous `redo` build system.

Now everything works normally.
