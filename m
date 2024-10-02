From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omada-software-controller: init at 6.3.0.45
Date: Wed, 02 Oct 2024 13:27:46 +0000
Message-ID: <345652.rc1784530820@nixpkgs.nixlore.dev>
In-Reply-To: <345652@nixpkgs.nixlore.dev>
References: <345652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345652#discussion_r1784530820
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omada-sdn-controller/package.nix b/pkgs/by-name/om/omada-sdn-controller/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +    ln -s ${dataDir}/data $out/data
> +
> +    # Adjust the data directory to point to a writeable path
> +    sed -i "s|^OMADA_HOME=.*|OMADA_HOME=\"${dataDir}\"|" $out/bin/control.sh
> +
> +    # Modify the file paths in properties to make sure they point to data directory
> +    sed -i "s|\.\./|${dataDir}/|" $out/properties.defaults/omada.properties
> +    sed -i "s|\.\./|${dataDir}/|" $out/properties.defaults/log4j2.properties

Please use substituteInPlace with --replace-fail to notice when it no longer matches.
