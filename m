From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/omnom: init module
Date: Fri, 22 Nov 2024 11:17:38 +0000
Message-ID: <357830.rc1853755935@nixpkgs.nixlore.dev>
In-Reply-To: <357830.patch.08cf9f301f9e@nixpkgs.nixlore.dev>
References: <357830@nixpkgs.nixlore.dev> <357830.patch.08cf9f301f9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357830#discussion_r1853755935
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/omnom.nix b/nixos/modules/services/misc/omnom.nix
> @@ -0,0 +1,182 @@
> [...]
> +        Group = cfg.group;
> +        ExecStart = ''
> +          ${lib.getExe cfg.package} listen \
> +            --config /etc/omnom/config.yml \
> +            ${lib.optionalString cfg.debug "-d"}
> +        '';
> +        StateDirectory = lib.mkIf (cfg.dataDir == "/var/lib/omnom") "omnom";
> +        StateDirectoryMode = lib.mkIf (cfg.dataDir == "/var/lib/omnom") "0750";

After looking at the omnom source code for a bit, the whole mode handling this module does seam a bit unnecessary. While the storage root folder is created with [777](https://github.com/asciimoo/omnom/blob/dbf40c9c50b74335286faea7c5070bba11dced83/storage/fs/fs.go#L97) perm, all snapshot/resource files are created with [600](https://github.com/asciimoo/omnom/blob/dbf40c9c50b74335286faea7c5070bba11dced83/storage/fs/fs.go#L78). IMHO we can completely remove all mode related code from the module.
