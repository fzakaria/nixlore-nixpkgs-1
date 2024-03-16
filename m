From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-desktop: init at 1.0.1
Date: Sat, 16 Mar 2024 11:06:24 +0000
Message-ID: <296127.rc1527153743@nixpkgs.nixlore.dev>
In-Reply-To: <296127.patch.2d76120d0cbc@nixpkgs.nixlore.dev>
References: <296127@nixpkgs.nixlore.dev> <296127.patch.2d76120d0cbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296127#discussion_r1527153743
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-desktop/package.nix b/pkgs/by-name/pr/protonmail-desktop/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  '';
> +
> +  preFixup = ''
> +    # Add command line args to wrapGApp.
> +    gappsWrapperArgs+=(
> +      --prefix LD_LIBRARY_PATH : ${rpath}
> +      --prefix PATH : ${binpath}
> +      --suffix PATH : ${lib.makeBinPath [ xdg-utils coreutils ]}

Why did you need them? I didn't see any crashes regarding missing dependencies
