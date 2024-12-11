From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kasmvnc: init at 1.3.3
Date: Wed, 11 Dec 2024 00:47:08 +0000
Message-ID: <363943.rc1879148851@nixpkgs.nixlore.dev>
In-Reply-To: <363943.patch.890b6a4c2f3d@nixpkgs.nixlore.dev>
References: <363943@nixpkgs.nixlore.dev> <363943.patch.890b6a4c2f3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363943#discussion_r1879148851
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kasmvnc-xvnc/package.nix b/pkgs/by-name/ka/kasmvnc-xvnc/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +
> +  xorgSource = xorgserver.src;
> +
> +  patchPhase = ''
> +    mkdir -p unix/xserver
> +    cp -R ${src}/unix/xserver unix/
> +    tar -xf ${xorgSource} -C unix/xserver --strip-components=1
> +    cd unix/xserver/

You cd here and never cd back; that isn't going to work.
