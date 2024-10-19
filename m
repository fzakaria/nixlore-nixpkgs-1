From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swapspace: init module
Date: Sat, 19 Oct 2024 15:11:31 +0000
Message-ID: <348588.rc1807380711@nixpkgs.nixlore.dev>
In-Reply-To: <348588.rc1800221887@nixpkgs.nixlore.dev>
References: <348588@nixpkgs.nixlore.dev> <348588.rc1800221887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348588#discussion_r1807380711
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/swapspace.nix b/nixos/modules/services/system/swapspace.nix
> @@ -0,0 +1,106 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      documentation = [ "man:swapspace(8)" ];
> +      description = "Swapspace, a dynamic swap space manager";
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = "${lib.getExe cfg.package} -c ${configFile}";
> +        Restart = "always";
> +        RestartSec = 30;

My mistake, I somehow thought that this was already done. You have to add `systemd.packages = [ cfg.package ];`, for example below `environment.systemPackages = [ cfg.package ];`.
When the `swapspace` package is built, the upstream unit config is copied to the output: https://github.com/NixOS/nixpkgs/blob/a0b1b922588da93b23b59d271570bb8068546b61/pkgs/tools/admin/swapspace/default.nix#L35
You can see this file, if you build the package with `nix-build -A swapspace` and then list all the files with `tree result`.
Then `systemd.packages = [ cfg.package ];` causes the file from the output to be symlinked to `/etc/systemd/system/swapspace.service`. The extra options set in the NixOS module are then written to a separate file in the Nix store and symlinked to `/etc/systemd/system/swapspace.service.d/overrides.conf`. systemd then merges the two files in memory when it reads them.
