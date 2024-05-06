From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: ReadWriteDirectories -> ReadWritePaths
Date: Mon, 06 May 2024 19:24:39 +0000
Message-ID: <309424.rc1591458343@nixpkgs.nixlore.dev>
In-Reply-To: <309424.rc1591381367@nixpkgs.nixlore.dev>
References: <309424@nixpkgs.nixlore.dev> <309424.rc1591381367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309424#discussion_r1591458343
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -360,14 +360,15 @@ in
>        serviceConfig = let
>          runOptions = ''--config ${configPath} ${optionalString (cfg.adapter != null) "--adapter ${cfg.adapter}"}'';
>        in {
> +        # Override the `ExecStart` line from upstream's systemd unit file by our own:

@emilylange Because the code and existing comment are unclear to anybody who didn't write them. They explain how one can reset a unit's `ExecStart`, but not _why_ we want to do that.

The info the reader needs is that we re-use upstream's unit file. That is not obvious. It is implicit by `systemd.packages = [ cfg.package ];`. It should be obvious on first read.
