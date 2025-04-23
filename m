From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nix.sshServe: add trusted option
Date: Wed, 23 Apr 2025 16:54:25 +0000
Message-ID: <401132.rc2056506605@nixpkgs.nixlore.dev>
In-Reply-To: <401132.patch.7b593827dda6@nixpkgs.nixlore.dev>
References: <401132@nixpkgs.nixlore.dev> <401132.patch.7b593827dda6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401132#discussion_r2056506605
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-ssh-serve.nix b/nixos/modules/services/misc/nix-ssh-serve.nix
> @@ -59,6 +65,8 @@ in
>      };
>      users.groups.nix-ssh = { };
>  
> +    nix.settings.trusted-users = lib.optional cfg.trusted "nix-ssh";

Probably should be `lib.mkIf cfg.trusted [ "nix-ssh" ]` technically (but it's not a blocker)
