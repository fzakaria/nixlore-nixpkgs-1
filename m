From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/quickwit: init
Date: Fri, 03 May 2024 23:25:19 +0000
Message-ID: <307808.rc1589804172@nixpkgs.nixlore.dev>
In-Reply-To: <307808.patch.731fc79d17ab@nixpkgs.nixlore.dev>
References: <307808@nixpkgs.nixlore.dev> <307808.patch.731fc79d17ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307808#discussion_r1589804172
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/quickwit.nix b/nixos/modules/services/search/quickwit.nix
> @@ -0,0 +1,74 @@
> [...]
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/quickwit run --config ${configFile}";
> +        StateDirectory = cfg.settings.data_dir;
> +        User = "quickwit";
> +        Group = "quickwit";
> +        ProtectHome = true;
> +        NoNewPrivileges = true;
> +        EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;

`optional` returns a list. Does `Environment` support that / does this type make sense? What does it get turned into if it evaluates to `[]`, or if one passed multiple ones?
