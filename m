From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/hardware/undervolt: Fix several issues
Date: Thu, 20 Jun 2024 17:16:01 +0000
Message-ID: <320288.rc1647898288@nixpkgs.nixlore.dev>
In-Reply-To: <320288.rc1641904191@nixpkgs.nixlore.dev>
References: <320288@nixpkgs.nixlore.dev> <320288.rc1641904191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320288#discussion_r1647898288
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/undervolt.nix b/nixos/modules/services/hardware/undervolt.nix
> @@ -165,7 +177,7 @@ in
>  
>      environment.systemPackages = [ cfg.package ];
>  
> -    systemd.services.undervolt = {
> +    systemd.services.undervolt = mkIf hasCliArgs {

> However, I guess we have to do this for undervolt. Both of your proposals are essentially doing so. The difference is maintaining all "important" flags or maintaining all "unimportant" flags like `verbose`.

You're correct. Here's my reasoning - if we maintain an inclusion list manually, and we miss adding a flag, then the result is that the module is unusable (i.e. this blocks rebuilds) unless users are copypasting and replacing the module entirely.

If we maintain an _exclusion_ list, and the exclusion list is missing an entry, the failure mode is that the service doesn't start - which can be fixed immediately by reading upstream docs and creating a GH issue/PR to add the exclusion entry. But in the meantime users can just add a flag and be on their way.

NB I am making the assumption that it's more likely to forget to add a new flag to either type of list, than to incorrectly add it. I'm also assuming it's likely to have more important flags than unimportant ones.
