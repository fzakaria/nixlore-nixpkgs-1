From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebuilderd: init at 0.22.1
Date: Sun, 03 Nov 2024 20:46:44 +0000
Message-ID: <343334.rc1827063360@nixpkgs.nixlore.dev>
In-Reply-To: <343334.patch.2c8bdd00fdf8@nixpkgs.nixlore.dev>
References: <343334@nixpkgs.nixlore.dev> <343334.patch.2c8bdd00fdf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343334#discussion_r1827063360
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rebuilderd/package.nix b/pkgs/by-name/re/rebuilderd/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    # install config files
> +    install -Dm 644 -t "$out/etc" contrib/confs/rebuilderd-sync.conf
> +    install -Dm 640 -t "$out/etc" contrib/confs/rebuilderd-worker.conf contrib/confs/rebuilderd.conf
> +
> +    # install rebuilder scripts
> +    install -Dm 755 -t "$out/usr/libexec/rebuilderd" worker/rebuilder-*.sh
> +
> +    installManPage contrib/docs/rebuilderd.1

Fails with:
```
Executing cargoInstallHook
install: cannot stat 'contrib/docs/rebuilderd.1': No such file or directory
```
