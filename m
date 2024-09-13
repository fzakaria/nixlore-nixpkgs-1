From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add pam_rssh support
Date: Fri, 13 Sep 2024 11:01:18 +0000
Message-ID: <336609.rc1758660480@nixpkgs.nixlore.dev>
In-Reply-To: <336609.rc1757709537@nixpkgs.nixlore.dev>
References: <336609@nixpkgs.nixlore.dev> <336609.rc1757709537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336609#discussion_r1758660480
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1068,6 +1082,57 @@ in
> [...]
> +
> +                This option is ignored if {option}`security.pam.rssh.settings.authorized_keys_command` is set.
> +
> +                If both this option and {option}`security.pam.rssh.settings.authorized_keys_command` are unset,
> +                the keys will be read from `''${HOME}/.ssh/authorized_keys`, which should be considered
> +                insecure.
> +              '';
> +              default = "/etc/ssh/authorized_keys.d/$ruser";

I just fear that if it is unset, it would fall back to reading the authorised keys for user `nobody`, which might be unexpected and could open a security loop hole in certain unusual configurations. If we really need a fallback, I would prefer `root` as somewhat less dangerous – an attacker already in possession of keys permitting remote log in as root can wreak havoc even without relying on pam_rssh.

Otherwise I would prefer an error, if `$ruser` cannot be expanded, over falling back to a path which is not guaranteed to contain no keys.
