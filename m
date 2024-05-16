From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Thu, 16 May 2024 17:24:45 +0000
Message-ID: <287923.rc1603762431@nixpkgs.nixlore.dev>
In-Reply-To: <287923.patch.84d174e31287@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev> <287923.patch.84d174e31287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#discussion_r1603762431
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
> @@ -0,0 +1,183 @@
> [...]
> +        ];
> +        wantedBy = [ "multi-user.target" ];
> +
> +        serviceConfig = {
> +          Type = "simple";
> +          User = cfg.user;
> +          Group = cfg.group;
> +          ExecStart = "${getExe cfg.package} --profile=${cfg.profileDir} --webui-port=${toString cfg.webuiPort} --torrenting-port=${toString cfg.torrentingPort}";

Should be escaped with `utils.escapeSystemdExecArgs`, also useful if we're making `--torrenting-port` optional.
