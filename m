From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ooklaserver: init at 2.11.1.2
Date: Wed, 03 Jul 2024 23:29:57 +0000
Message-ID: <324410.rc1664907187@nixpkgs.nixlore.dev>
In-Reply-To: <324410.patch.155b675882ae@nixpkgs.nixlore.dev>
References: <324410@nixpkgs.nixlore.dev> <324410.patch.155b675882ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324410#discussion_r1664907187
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oo/ooklaserver/package.nix b/pkgs/by-name/oo/ooklaserver/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    tar -xvf $src
> +    unzip ${filenameMapping.${stdenv.system}}
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm555 OoklaServer "$out/bin/OoklaServer"
> +    cp OoklaServer.properties.default "$out"

Please somewhat adhere to the FHS, e.g. `/etc/OoklaServer.properties.default`
