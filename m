From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Thu, 27 Feb 2025 12:42:58 +0000
Message-ID: <344300.rc1973511479@nixpkgs.nixlore.dev>
In-Reply-To: <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev> <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#discussion_r1973511479
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.md b/nixos/modules/services/web-apps/immich.md
> @@ -0,0 +1,269 @@
> [...]
> +[Configuring](#module-immich-configuring).
> +
> +After building and switching to the new configuration, you should
> +stop the newly started `immich-server.service` and
> +`immich-machine-learning.service` units.
> +
> +```console
> +# systemctl stop immich-server.service immich-machine-learning.service

Nit: It's slightly cleaner to stop these via the provided slice as that includes all of Immich's services in case there are any new ones in the future.

```suggestion
# systemctl stop system-immich.slice
```
