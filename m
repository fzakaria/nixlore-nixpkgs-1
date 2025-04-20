From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gancio: fix quotes and indentation, exec into configured user
Date: Sun, 20 Apr 2025 01:10:16 +0000
Message-ID: <397194.rc2051610931@nixpkgs.nixlore.dev>
In-Reply-To: <397194.patch.b760ece2bfc8@nixpkgs.nixlore.dev>
References: <397194@nixpkgs.nixlore.dev> <397194.patch.b760ece2bfc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397194#discussion_r2051610931
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
> @@ -174,10 +168,14 @@ in
> [...]
> +        echo '#!${pkgs.runtimeShell}
> +        cd /var/lib/gancio/
> +        sudo=exec
> +        if [[ "$USER" != ${cfg.user} ]]; then
> +          sudo="exec /run/wrappers/bin/sudo -u ${cfg.user}"
> +        fi
> +        $sudo ${lib.getExe cfg.package} ''${1:--help}
> +        ' > $out/bin/gancio

It would be better to use EOF, but fine
