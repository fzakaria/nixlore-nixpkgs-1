From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kerberos_server: use krb format generator, plus misc cleanup
Date: Sun, 11 Feb 2024 15:04:07 +0000
Message-ID: <287611.rc1485611338@nixpkgs.nixlore.dev>
In-Reply-To: <287611.patch.195d155a1c43@nixpkgs.nixlore.dev>
References: <287611@nixpkgs.nixlore.dev> <287611.patch.195d155a1c43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287611#discussion_r1485611338
X-GitHub-Login: dblsaiko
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

```suggestion
      partOf = [ "kdc.target" ];
      wantedBy = [ "kdc.target" ];
```

What's the reason for making these target names dependent on the implementation? I feel like you could just have a "kdc" target for both MIT and Heimdal, especially since you can only have one or the other anyway.
