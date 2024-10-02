From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omada-software-controller: init at 6.3.0.45
Date: Wed, 02 Oct 2024 13:27:09 +0000
Message-ID: <345652.rc1784529846@nixpkgs.nixlore.dev>
In-Reply-To: <345652@nixpkgs.nixlore.dev>
References: <345652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345652#discussion_r1784529846
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omada-sdn-controller/package.nix b/pkgs/by-name/om/omada-sdn-controller/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +    sed -i "s|\.\./|${dataDir}/|" $out/properties.defaults/omada.properties
> +    sed -i "s|\.\./|${dataDir}/|" $out/properties.defaults/log4j2.properties
> +
> +    # Adjust the control script and let it provide all files in the data directory
> +    # structure as expected, which includes copying the initial packages files to the
> +    # data directory and linking packages libraries into the data directory,
> +    # right after the check whether the current user has root permissions.
> +    sed -i -e "/^check_root_perms$/a \\

Why not use substituteInPlace?
