From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add pam_rssh support
Date: Thu, 12 Sep 2024 23:26:08 +0000
Message-ID: <336609.rc1757709537@nixpkgs.nixlore.dev>
In-Reply-To: <336609.patch.972976d903bb@nixpkgs.nixlore.dev>
References: <336609@nixpkgs.nixlore.dev> <336609.patch.972976d903bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336609#discussion_r1757709537
X-GitHub-Login: Majiir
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

nit: What do you think about this?

```suggestion
              default = "/etc/ssh/authorized_keys.d/\${ruser:nobody}";
```

This is how I have `rssh` currently configured, but I don't remember exactly why. Maybe there was some situation where `ruser` was unset, and that caused an error? I also think it's acceptable as-is.
