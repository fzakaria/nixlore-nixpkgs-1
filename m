From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/quickwit: init
Date: Sat, 04 May 2024 01:54:31 +0000
Message-ID: <307808.rc1589851877@nixpkgs.nixlore.dev>
In-Reply-To: <307808.rc1589804172@nixpkgs.nixlore.dev>
References: <307808@nixpkgs.nixlore.dev> <307808.rc1589804172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307808#discussion_r1589851877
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

I checked it, it does indeed work. It renders into multiple entries:

```
EnvironmentFile=/home/niklas/testfile
EnvironmentFile=/home/niklas/testfile2
```
