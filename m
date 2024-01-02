From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flood: init
Date: Tue, 02 Jan 2024 22:03:27 +0000
Message-ID: <269726.rc1439903216@nixpkgs.nixlore.dev>
In-Reply-To: <269726.patch.aff5b3aa1a95@nixpkgs.nixlore.dev>
References: <269726@nixpkgs.nixlore.dev> <269726.patch.aff5b3aa1a95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269726#discussion_r1439903216
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/flood.nix b/nixos/modules/services/torrent/flood.nix
> @@ -0,0 +1,287 @@
> [...]
> +      systemd.services.flood =
> +        {
> +          after = [ "network.target" ];
> +          description = "Flood Daemon";
> +          wantedBy = [ "multi-user.target" ];
> +          path = [ pkgs.mediainfo ];
> +          serviceConfig = {
> +            ExecStart = "${cfg.package}/bin/flood ${lib.concatStringsSep " " args}";

The technically correct one:

```suggestion
            ExecStart = "${cfg.package}/bin/flood ${lib.escapeShellArgs " " args}";
```
