From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrpc: 3.4.0 -> 3.5.0; add systemd user service
Date: Mon, 28 Oct 2024 20:22:46 +0000
Message-ID: <351774.rc1819700392@nixpkgs.nixlore.dev>
In-Reply-To: <351774.rc1818459461@nixpkgs.nixlore.dev>
References: <351774@nixpkgs.nixlore.dev> <351774.rc1818459461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351774#discussion_r1819700392
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arrpc/package.nix b/pkgs/by-name/ar/arrpc/package.nix
> @@ -1,31 +1,39 @@
> [...]
> +  npmDepsHash = "sha256-lw6pngFC2Pnk+I8818TOTwN4r+8IsjvdMYIyTsTi49g=";
>  
>    dontNpmBuild = true;
>  
> +  postInstall = ''
> +    mkdir -p $out/share/systemd/user
> +    substitute ${./arrpc.service} $out/share/systemd/user/arrpc.service \
> +      --subst-var-by arrpc $out/bin/arrpc

I think it is standard. Packages like `thunar` and `syncthing` all installs a service file there. Example:

https://github.com/NixOS/nixpkgs/blob/c08e797454167d72e105c984a2e7452f15a99c07/pkgs/desktops/xfce/core/thunar/wrapper.nix#L22-L31

It will be picked up by system if `config.systemd.packages` includes the package. My concern is whether it should be a system unit or a user unit.
