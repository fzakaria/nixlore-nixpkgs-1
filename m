From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos: replace activationScripts 2/x
Date: Wed, 29 Nov 2023 17:30:20 +0000
Message-ID: <267983.rc1409643929@nixpkgs.nixlore.dev>
In-Reply-To: <267983.patch.1c22b64fc97f@nixpkgs.nixlore.dev>
References: <267983@nixpkgs.nixlore.dev> <267983.patch.1c22b64fc97f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267983#discussion_r1409643929
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/basic.nix b/nixos/tests/nextcloud/basic.nix
> @@ -13,10 +13,15 @@ in {
> [...]
> +        wantedBy = [ "sysinit.target" ];
> +        before = [ "sysinit.target" ];
> +        unitConfig.DefaultDependencies = false;
> +        script = ''
> +          echo "http://nextcloud/remote.php/dav/files/${adminuser} ${adminuser} ${adminpass}" > /tmp/davfs2-secrets
> +          chmod 600 /tmp/davfs2-secrets
> +        '';
> +      };

I think this is `systemd.tmpfiles` `f`
