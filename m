From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: disable `authorizedKeysInHomedir` by default
Date: Tue, 17 Sep 2024 12:43:08 +0000
Message-ID: <309025.rc1763178096@nixpkgs.nixlore.dev>
In-Reply-To: <309025.patch.6c62fbf53937@nixpkgs.nixlore.dev>
References: <309025@nixpkgs.nixlore.dev> <309025.patch.6c62fbf53937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309025#discussion_r1763178096
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -302,7 +302,8 @@ in
>  
>        authorizedKeysInHomedir = lib.mkOption {
>          type = lib.types.bool;
> -        default = true;
> +        default = lib.versionOlder config.system.stateVersion "24.11";
> +        defaultText = "`false` unless [](#opt-system.stateVersion) is 24.05 or older";

![image](https://github.com/user-attachments/assets/0d3596ae-2887-4483-8003-084cadc2156f)
