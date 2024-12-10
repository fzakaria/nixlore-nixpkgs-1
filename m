From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] multipass: 1.14.0 -> 1.15.0
Date: Tue, 10 Dec 2024 15:19:17 +0000
Message-ID: <363626.rc1878299404@nixpkgs.nixlore.dev>
In-Reply-To: <363626.patch.e5fd403ad011@nixpkgs.nixlore.dev>
References: <363626@nixpkgs.nixlore.dev> <363626.patch.e5fd403ad011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363626#discussion_r1878299404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multipass/gui.nix b/pkgs/by-name/mu/multipass/gui.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +    cp $out/share/applications/multipass.gui.autostart.desktop \
> +      $out/share/applications/multipass.gui.desktop
> +  '';
> +
> +  extraWrapProgramArgs = ''
> +    --prefix LD_LIBRARY_PATH : '${multipassd}/lib'
> +  '';

Can we use patchelf instead? LD_LIBRARY_PATH is only a last resort if nothing can be used
