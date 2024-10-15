From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openafsServer: automatic extraction of authentication keys from Kerberos 5 service keytab
Date: Tue, 15 Oct 2024 11:41:48 +0000
Message-ID: <337101.rc1801005795@nixpkgs.nixlore.dev>
In-Reply-To: <337101.patch.b7338be07ab2@nixpkgs.nixlore.dev>
References: <337101@nixpkgs.nixlore.dev> <337101.patch.b7338be07ab2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337101#discussion_r1801005795
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/openafs/server.nix b/nixos/modules/services/network-filesystems/openafs/server.nix
> @@ -296,13 +391,16 @@ in {
> [...]
>          ];
>          preStart = ''
>            mkdir -m 0755 -p /var/openafs
>            ${optionalString (netInfo != null) "cp ${netInfo} /var/openafs/netInfo"}
>            ${optionalString useBuCellServDB "cp ${buCellServDB}"}
> +        '' + lib.optionalString (cfg.authentication.keytab != null) ''
> +          rm -f /etc/openafs/server/KeyFileExt
> +          ${asetkeyScript}

Create `/etc/openafs/server/KeyFileExt` with proper access rights, first (e.g. 600). I am not sure whether asetkey does that on its own or just uses the current umask.
