From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openafsServer: automatic extraction of authentication keys from Kerberos 5 service keytab
Date: Fri, 15 Nov 2024 16:47:41 +0000
Message-ID: <337101.rc1844165762@nixpkgs.nixlore.dev>
In-Reply-To: <337101.patch.b7338be07ab2@nixpkgs.nixlore.dev>
References: <337101@nixpkgs.nixlore.dev> <337101.patch.b7338be07ab2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337101#discussion_r1844165762
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/openafs/server.nix b/nixos/modules/services/network-filesystems/openafs/server.nix
> @@ -296,13 +400,16 @@ in {
> [...]
>          ];
>          preStart = ''
>            mkdir -m 0755 -p /var/openafs
>            ${optionalString (netInfo != null) "cp ${netInfo} /var/openafs/netInfo"}
>            ${optionalString useBuCellServDB "cp ${buCellServDB}"}
> +        '' + lib.optionalString (cfg.authentication.keytab != null) ''
> +          rm -f /etc/openafs/server/KeyFileExt
> +          ${asetkeyScript}

I just noticed that `asetkeyScript` never calls `asetkey` when the configured principal is not in the keytable or the keytable cannot be read. Thus, `KeyFileExt` never gets created. Please, make `preStart` fail with a descriptive error message in that case.
