From: "linuxissuper" <linuxissuper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt-panel-profiles: init at 1.1
Date: Sun, 02 Feb 2025 13:08:52 +0000
Message-ID: <368665.rc1938488558@nixpkgs.nixlore.dev>
In-Reply-To: <368665.rc1915564487@nixpkgs.nixlore.dev>
References: <368665@nixpkgs.nixlore.dev> <368665.rc1915564487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368665#discussion_r1938488558
X-GitHub-Login: linuxissuper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lx/lxqt-panel-profiles/package.nix b/pkgs/by-name/lx/lxqt-panel-profiles/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  mypython = python3Packages.python.withPackages (ps: [
> +    ps.pyqt6
> +  ]);
> +
> +  postPatch = ''
> +    substituteInPlace usr/bin/lxqt-panel-profiles \
> +    --replace-fail "/bin/bash" "${bash}/bin/bash" \
> +    --replace-fail 'cp -r /usr/share/lxqt-panel-profiles/layouts $XDG_DATA_HOME/lxqt-panel-profiles' 'cp -r /usr/share/lxqt-panel-profiles/layouts $XDG_DATA_HOME/lxqt-panel-profiles; chmod -R u+w,g+w $XDG_DATA_HOME/lxqt-panel-profiles;' \

ehm, it copies the files from the nix store  
of course there are no write permissions 😅 🙈
