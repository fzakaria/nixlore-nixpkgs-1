From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: ReadWriteDirectories -> ReadWritePaths
Date: Mon, 06 May 2024 19:53:44 +0000
Message-ID: <309424.rc1591485788@nixpkgs.nixlore.dev>
In-Reply-To: <309424.rc1591381367@nixpkgs.nixlore.dev>
References: <309424@nixpkgs.nixlore.dev> <309424.rc1591381367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309424#discussion_r1591485788
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -360,14 +360,15 @@ in
>        serviceConfig = let
>          runOptions = ''--config ${configPath} ${optionalString (cfg.adapter != null) "--adapter ${cfg.adapter}"}'';
>        in {
> +        # Override the `ExecStart` line from upstream's systemd unit file by our own:

I still don't necessarily agree with this, mostly because it's a quite common pattern in nixpkgs, but that's fine.

If you believe this is a valuable addition, let's keep it :)

Thanks a lot for sharing your thoughts on this!
