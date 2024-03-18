From: "rsniezek" <rsniezek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-desktop: init at 1.0.1
Date: Mon, 18 Mar 2024 09:38:09 +0000
Message-ID: <296127.rc1528190617@nixpkgs.nixlore.dev>
In-Reply-To: <296127.rc1527153743@nixpkgs.nixlore.dev>
References: <296127@nixpkgs.nixlore.dev> <296127.rc1527153743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296127#discussion_r1528190617
X-GitHub-Login: rsniezek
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

Seems those were not needed after all. makeWrapper is enough.
