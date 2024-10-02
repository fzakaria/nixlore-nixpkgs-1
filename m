From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omada-software-controller: init at 6.3.0.45
Date: Wed, 02 Oct 2024 15:49:10 +0000
Message-ID: <345652.rc1784813759@nixpkgs.nixlore.dev>
In-Reply-To: <345652.rc1784530250@nixpkgs.nixlore.dev>
References: <345652@nixpkgs.nixlore.dev> <345652.rc1784530250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345652#discussion_r1784813759
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omada-sdn-controller/package.nix b/pkgs/by-name/om/omada-sdn-controller/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +    # data directory and linking packages libraries into the data directory,
> +    # right after the check whether the current user has root permissions.
> +    sed -i -e "/^check_root_perms$/a \\
> +    mkdir -p ${dataDir} \\
> +    [ ! -d "${dataDir}/properties" ] && cp -r $out/properties.defaults ${dataDir}/properties \\
> +    chmod +w -R ${dataDir}/properties \\
> +    [ ! -d "${dataDir}/data" ] && cp -r $out/data.defaults ${dataDir}/data \\
> +    chmod +w -R ${dataDir}/data \\

Sorry, I meant why do we need the if here. Does the directory not always exist?

If that all belongs to the sed then please use a patch instead to make it easier to manage and update.
