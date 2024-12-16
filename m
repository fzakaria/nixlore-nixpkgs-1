From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] falkor: init at 0.0.92
Date: Mon, 16 Dec 2024 20:47:41 +0000
Message-ID: <357021.rc1887568373@nixpkgs.nixlore.dev>
In-Reply-To: <357021.patch.b5518622b6a4@nixpkgs.nixlore.dev>
References: <357021@nixpkgs.nixlore.dev> <357021.patch.b5518622b6a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357021#discussion_r1887568373
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/falkor/package.nix b/pkgs/by-name/fa/falkor/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    mv usr/share $out/share
> +    sed -i "s|Exec=.*|Exec=$out/bin/falkor|" $out/share/applications/*.desktop
> +    mv opt/falkor $out/opt
> +    makeWrapper ${lib.getExe electron} $out/bin/falkor \

Since we're using our own electron, most of the files are not necessary inside the opt directory.
IIRC we only copy `resources/` `resources.pak` and `locales/`.
See other electron apps inside nixpkgs as an example.
