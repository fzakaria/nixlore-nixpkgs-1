From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/maubot: init
Date: Tue, 28 Nov 2023 11:22:41 +0000
Message-ID: <265368.rc1407609799@nixpkgs.nixlore.dev>
In-Reply-To: <265368.rc1407580337@nixpkgs.nixlore.dev>
References: <265368@nixpkgs.nixlore.dev> <265368.rc1407580337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265368#discussion_r1407609799
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/maubot.nix b/nixos/modules/services/matrix/maubot.nix
> @@ -0,0 +1,445 @@
> [...]
> +      home = cfg.dataDir;
> +      # otherwise StateDirectory is enough
> +      createHome = lib.mkIf (cfg.dataDir != "/var/lib/maubot") true;
> +      isSystemUser = true;
> +    };
> +
> +    users.groups.maubot = { };
> +

`mbc` is supposed to be used on the developer's workstation, but overall sure, I could do that, it may be more convenient for some people. I don't think running as the maubot user makes sense here though, what if the user is uploading a plugin from their home directory?
