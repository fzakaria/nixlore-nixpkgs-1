From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/public-inbox: bind key and cert paths
Date: Mon, 20 Jan 2025 19:12:52 +0000
Message-ID: <375048.r2563034187@nixpkgs.nixlore.dev>
In-Reply-To: <375048@nixpkgs.nixlore.dev>
References: <375048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375048#pullrequestreview-2563034187
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Good improvement, thanks.

For the record, in the case of an ACME certificate, this is what I was using (for `public-inbox-imapd`, because my `public-inbox-httpd` is behind an nginx reverse proxy which already handles that):
```nix
      systemd.services.public-inbox-imapd = { 
        wants = [ "acme-selfsigned-${domain}.service" "acme-${domain}.service" ];
        after = [ "acme-selfsigned-${domain}.service" ];
        serviceConfig = { 
          SupplementaryGroups = [ config.users.groups."acme".name ];
          BindReadOnlyPaths = [ "/var/lib/acme/${domain}" ];
        };  
      };
```

Another improvement could be to set `key` to `/run/credentials/public-inbox-${proto}.service/key` and use:
```
LoadCredential="key:${cfg.${proto}.key}"
```
[To load a credential from disk, from an AF_UNIX socket, or propagate them from a system credential](https://systemd.io/CREDENTIALS/).

Yet another improvement would be to support `LoadCredentialEncrypted=`, eg. when the `key` contains a credential name (as in `foo:/path/to/key`), to set `key` to `/run/credentials/public-inbox-${proto}.service/${lib.head keyCred}` as in https://github.com/NixOS/nixpkgs/blob/1be2382e836029373572ab0e4b536e74f5e771c2/nixos/modules/services/misc/radicle.nix#L271-L282

In any case, this PR is already good enough for me to be merged. Thanks!

Reviewed-by: ju1m <ju1m@users.noreply.github.com>
