From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: Make `~/.ssh/authorized_keys` optional in AuthorizedKeysFiles
Date: Tue, 30 Apr 2024 21:36:41 +0000
Message-ID: <279894.rc1585550552@nixpkgs.nixlore.dev>
In-Reply-To: <279894.rc1585548152@nixpkgs.nixlore.dev>
References: <279894@nixpkgs.nixlore.dev> <279894.rc1585548152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279894#discussion_r1585550552
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -296,6 +296,13 @@ in
> [...]
>        };
>  
> +      authorizedKeysInHomedir = mkEnableOption ''
> +        the use of the `~/.ssh/authorized_keys` file.
> +
> +        Otherwise, the only files trusted by default are those in `/etc/ssh/authorized_keys.d`,
> +        *i.e.* SSH keys from [](#opt-users.users._name_.openssh.authorizedKeys.keys)
> +      '' // { default = lib.versionAtLeast "23.11" config.system.stateVersion; };

Then it should be `24.05`
