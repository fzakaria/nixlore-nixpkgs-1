From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/aide: init module
Date: Wed, 22 May 2024 05:40:52 +0000
Message-ID: <269375.rc1609289419@nixpkgs.nixlore.dev>
In-Reply-To: <269375.patch.cdc64bb9174d@nixpkgs.nixlore.dev>
References: <269375@nixpkgs.nixlore.dev> <269375.patch.cdc64bb9174d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269375#discussion_r1609289419
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/aide.nix b/nixos/modules/services/security/aide.nix
> @@ -0,0 +1,145 @@
> [...]
> +    database=${cfg.database_url}
> +
> +    # The location of the log file
> +    log_file=/var/log/aide/aide.log
> +
> +    # Directories to be checked
> +    ${lib.concatStringsSep "\n" (map (dir: ''
> +    ${dir} NORMAL

When trying to evaluate the configuration, I get the error: group 'NORMAL' is not defined, which is true according to the [GROUPS section in the man page](https://github.com/aide/aide/blob/v0.18.x/doc/aide.conf.5#L403-L421)
