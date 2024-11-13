From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openafsServer: automatic extraction of authentication keys from Kerberos 5 service keytab
Date: Wed, 13 Nov 2024 13:09:24 +0000
Message-ID: <337101.rc1840242957@nixpkgs.nixlore.dev>
In-Reply-To: <337101.rc1801005795@nixpkgs.nixlore.dev>
References: <337101@nixpkgs.nixlore.dev> <337101.rc1801005795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337101#discussion_r1840242957
X-GitHub-Login: nessdoor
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

This is not necessary and officially discouraged, as `asetkey` is the only upstream-endorsed method for adding extended keys.
From my tests, `asetkey` (or rather, the BOS server) creates its files with the correct permissions by default.
