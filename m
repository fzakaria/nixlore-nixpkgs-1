From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/maubot: init
Date: Tue, 28 Nov 2023 13:28:10 +0000
Message-ID: <265368.rc1407763799@nixpkgs.nixlore.dev>
In-Reply-To: <265368.rc1407580337@nixpkgs.nixlore.dev>
References: <265368@nixpkgs.nixlore.dev> <265368.rc1407580337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265368#discussion_r1407763799
X-GitHub-Login: 999eagle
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

Hmm it's been a while since I've used it myself but the [docs](https://docs.mau.fi/maubot/usage/cli/auth.html) do refer to config options.
