From: "igor-ramazanov" <igor-ramazanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/headplane: init module, 0.6.1
Date: Tue, 15 Apr 2025 09:54:11 +0000
Message-ID: <398667.rc2044142685@nixpkgs.nixlore.dev>
In-Reply-To: <398667.rc2043483295@nixpkgs.nixlore.dev>
References: <398667@nixpkgs.nixlore.dev> <398667.rc2043483295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398667#discussion_r2044142685
X-GitHub-Login: igor-ramazanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headplane/package.nix b/pkgs/by-name/he/headplane/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    cp -r build $out/share/headplane/
> +    sed -i "s;$PWD;../..;" $out/share/headplane/build/server/index.js
> +    makeWrapper ${lib.getExe nodejs_22} $out/bin/headplane \
> +        --chdir $out/share/headplane \
> +        --add-flags $out/share/headplane/build/server/index.js
> +    runHook postInstall
> +  '';
> +})

Done
