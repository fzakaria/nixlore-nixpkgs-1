From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/hardware/undervolt: Fix several issues
Date: Thu, 20 Jun 2024 16:16:08 +0000
Message-ID: <320288.rc1647830376@nixpkgs.nixlore.dev>
In-Reply-To: <320288.rc1641904191@nixpkgs.nixlore.dev>
References: <320288@nixpkgs.nixlore.dev> <320288.rc1641904191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320288#discussion_r1647830376
X-GitHub-Login: Pandapip1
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

> Maintaining a list of every single flag by hand is error prone.

No, it's not? It's necessarily less error prone than having it programmatically update.

Since there doesn't seem to be consensus here, I've asked the Nix/NixOS discord to contribute to this discussion.
