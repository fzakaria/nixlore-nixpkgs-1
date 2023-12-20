From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hotcrp: init at 3.0b3
Date: Wed, 20 Dec 2023 05:31:18 +0000
Message-ID: <275405.rc1432266091@nixpkgs.nixlore.dev>
In-Reply-To: <275405.patch.f7f7d3d0eba8@nixpkgs.nixlore.dev>
References: <275405@nixpkgs.nixlore.dev> <275405.patch.f7f7d3d0eba8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275405#discussion_r1432266091
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hotcrp.nix b/nixos/modules/services/web-apps/hotcrp.nix
> @@ -0,0 +1,199 @@
> [...]
> +        if [[ ! -d ${dataDir} ]]; then
> +        echo "hotcrp: unable to find directory '${dataDir}' for ${key}, creating it and initializing the database..."
> +        mkdir -p ${dataDir} || (mv ${dataDir} ${dataDir}.old && exit 1)
> +        cp -r ${cfg.package}/* ${dataDir}/ || (mv ${dataDir} ${dataDir}.old && exit 1)
> +        cd ${dataDir} # everything below is in dataDir
> +        ./lib/createdb.sh --batch ${key} --replace || (mv ${dataDir} ${dataDir}.old && exit 1)
> +        chown -R ${cfg.user}:${cfg.group} . || (mv ${dataDir} ${dataDir}.old && exit 1)
> +        chmod 777 -R  . || (mv ${dataDir} ${dataDir}.old && exit 1)

Why to use chmod 777?
