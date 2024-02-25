From: "imlonghao" <imlonghao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgmatic: added test
Date: Sun, 25 Feb 2024 12:28:36 +0000
Message-ID: <290913.rc1501810964@nixpkgs.nixlore.dev>
In-Reply-To: <290913.rc1501341848@nixpkgs.nixlore.dev>
References: <290913@nixpkgs.nixlore.dev> <290913.rc1501341848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290913#discussion_r1501810964
X-GitHub-Login: imlonghao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgmatic.nix b/nixos/modules/services/backup/borgmatic.nix
> @@ -100,5 +100,10 @@ in
>  
>      # Workaround: https://github.com/NixOS/nixpkgs/issues/81138
>      systemd.timers.borgmatic.wantedBy = [ "timers.target" ];
> +
> +    system.checks = singleton (pkgs.runCommandCC "config validation" { } ''
> +        ${pkgs.borgmatic}/bin/borgmatic -c ${cfgfile} config validate

> I'm not sure if a missing encryption_passphrase would fail the check though.

It will fail with exit 1

```
# head -2 /etc/borgmatic.d/filebrowser.yaml
compression: zstd
encryption_passphrase: ${FILEBROWSER_BORG_PASSPHRASE}

# borgmatic config validate
/etc/borgmatic.d/filebrowser.yaml: Error parsing configuration file
Cannot find variable FILEBROWSER_BORG_PASSPHRASE in environment
```

> Do you think it'd make sense to add an option to disable the check like with varnish?

Sounds good
