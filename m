From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geoserver: add service
Date: Tue, 11 Jun 2024 12:11:21 +0000
Message-ID: <318188.rc1634751910@nixpkgs.nixlore.dev>
In-Reply-To: <318188.patch.5924550167bf@nixpkgs.nixlore.dev>
References: <318188@nixpkgs.nixlore.dev> <318188.patch.5924550167bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318188#discussion_r1634751910
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/geoserver.nix b/nixos/modules/services/web-apps/geoserver.nix
> @@ -0,0 +1,76 @@
> [...]
> +      environment = {
> +        GEOSERVER_HOME = "${cfg.package}/share/geoserver";
> +        GEOSERVER_DATA_DIR = "${cfg.datadir}";
> +        JAVA_OPTS = "${cfg.jvmOpts}";
> +      };
> +
> +      serviceConfig = {
> +        User = cfg.user;

* I suggest to use systemd's `DynamicUser` instead of real user/group.

See for example here: https://github.com/NixOS/nixpkgs/blob/d51f8579f03a76718d643dd184ae964e6f0dd751/nixos/modules/services/matrix/matrix-sliding-sync.nix#L96

* It is also worth to consider to use `StateDirectory` instead of manual `datadir` configuration.
