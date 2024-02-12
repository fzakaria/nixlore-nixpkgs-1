From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kerberos_server: use krb format generator, plus misc cleanup
Date: Mon, 12 Feb 2024 16:55:49 +0000
Message-ID: <287611.rc1486490163@nixpkgs.nixlore.dev>
In-Reply-To: <287611.rc1485611338@nixpkgs.nixlore.dev>
References: <287611@nixpkgs.nixlore.dev> <287611.rc1485611338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287611#discussion_r1486490163
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/kerberos/heimdal.nix b/nixos/modules/services/system/kerberos/heimdal.nix
> @@ -1,68 +1,82 @@
> [...]
> -      wantedBy = [ "multi-user.target" ];
> -      preStart = ''
> -        mkdir -m 0755 -p ${stateDir}
> -      '';
> -      serviceConfig.ExecStart =
> -        "${kerberos}/libexec/kadmind --config-file=/etc/heimdal-kdc/kdc.conf";
> +      partOf = [ "heimdal.target" ];
> +      wantedBy = [ "heimdal.target" ];

No good reason, other than that it made sense to me at the time of writing. But not all of the services are the `kdc`, so calling it `kdc` can be a bit confusing. Would you be okay calling the slice and target `system-kerberos-server.slice` and `kerberos-server.target`?
