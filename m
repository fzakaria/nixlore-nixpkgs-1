From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torrentstream: init at 1.0.1.6
Date: Thu, 19 Oct 2023 21:51:03 +0000
Message-ID: <261745.rc1366176564@nixpkgs.nixlore.dev>
In-Reply-To: <261745.patch.35e26176f1b6@nixpkgs.nixlore.dev>
References: <261745@nixpkgs.nixlore.dev> <261745.patch.35e26176f1b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261745#discussion_r1366176564
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/torrentstream.nix b/nixos/modules/services/torrent/torrentstream.nix
> @@ -0,0 +1,53 @@
> [...]
> +  };
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.torrentstream = {
> +      after = [ "network.target" ];
> +      description = "TorrentStream Daemon";
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        ExecStart = (lib.getExe cfg.package);

nit:

```suggestion
        ExecStart = lib.getExe cfg.package;
```
