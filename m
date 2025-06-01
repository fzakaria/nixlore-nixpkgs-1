From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dsnet: init at 0.8.1, nixos/dsnet: init
Date: Sun, 01 Jun 2025 21:53:09 +0000
Message-ID: <408421.rc2119632200@nixpkgs.nixlore.dev>
In-Reply-To: <408421.patch.eb01e02bd5c9@nixpkgs.nixlore.dev>
References: <408421@nixpkgs.nixlore.dev> <408421.patch.eb01e02bd5c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408421#discussion_r2119632200
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dsnet.nix b/nixos/modules/services/networking/dsnet.nix
> @@ -0,0 +1,360 @@
> [...]
> +        # consider the service to be active after process exits, so it can be
> +        # reloaded
> +        RemainAfterExit = true;
> +      };
> +
> +      reload = ''
> +        cat ${patchFile} | ${lib.getExe cfg.package} patch
> +        cat ${patchFile} | ${lib.getExe cfg.package} sync

These also need to be ported to use pipe redirections
```suggestion
        ${lib.getExe cfg.package} patch < ${patchFile}
        ${lib.getExe cfg.package} sync < ${patchFile}
```
