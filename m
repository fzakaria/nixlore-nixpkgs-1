From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autotier: init at 1.2.0, lib45d: init at 0.3.6, nixos/autotierfs: init module
Date: Sun, 27 Oct 2024 18:35:50 +0000
Message-ID: <335846.rc1818157137@nixpkgs.nixlore.dev>
In-Reply-To: <335846.patch.9c4822421b23@nixpkgs.nixlore.dev>
References: <335846@nixpkgs.nixlore.dev> <335846.patch.9c4822421b23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335846#discussion_r1818157137
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autotier/package.nix b/pkgs/by-name/au/autotier/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    # Scripts
> +    cp script/autotier-init-dirs $out/bin/
> +    chmod 755 $out/bin/autotier-init-dirs
> +
> +    # Default config
> +    mkdir -p $out/etc
> +    cp -n doc/autotier.conf.template $out/etc/autotier.conf
> +  '';

also needs preInstall/postInstall.

You can probably use `install` instead of `mkdir`, `cp` and `chmod` for cases where you are copying individual files. Additionally `installShellFiles` might be useful for things like installing completions or man pages.
