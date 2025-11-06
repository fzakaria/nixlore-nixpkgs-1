From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linger-users: Fix strict shell checks, fix for mutable users
Date: Thu, 06 Nov 2025 08:58:04 +0000
Message-ID: <363209.rc2498084690@nixpkgs.nixlore.dev>
In-Reply-To: <363209.patch.531d3a9a45e8@nixpkgs.nixlore.dev>
References: <363209@nixpkgs.nixlore.dev> <363209.patch.531d3a9a45e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363209#discussion_r2498084690
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -893,29 +893,46 @@ in
> [...]
> +      systemd.services.linger-users = {
>          wantedBy = [ "multi-user.target" ];
>          after = [ "systemd-logind.service" ];
>          requires = [ "systemd-logind.service" ];
>  
>          script =
>            let
>              lingerDir = "/var/lib/systemd/linger";

It may make sense to define `systemd.services.linger-users.serviceConfig.StateDirectory = "systemd/linger"`, then `mkdir -vp ${lingerDir}` can be removed.

Similarly, setting `systemd.services.linger-users.serviceConfig.WorkingDirectory = "/var/lib/systemd/linger"` would allow removing the `cd ${lingerDir}`.

The benefit of doing these things: Systemd would ensure the directory exists and has the correct permission bits, and it can also be cleaned up properly.
