From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Replace simple activationScripts
Date: Tue, 24 Oct 2023 20:13:02 +0000
Message-ID: <263203.rc1370762767@nixpkgs.nixlore.dev>
In-Reply-To: <263203@nixpkgs.nixlore.dev>
References: <263203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263203#discussion_r1370762767
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -703,7 +703,7 @@ in {
>      '';
>  
>      # Warn about user accounts with deprecated password hashing schemes
> -    system.activationScripts.hashes = {
> +    system.activationScripts.hashes = if !config.boot.initrd.systemd.enable then {

Seems like this warning should make it to somewhere better whether systemd initrd is enabled or not, rather than simply hiding it when systemd initrd is enabled.
