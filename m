From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos: replace activationScripts 2/x
Date: Sat, 16 Dec 2023 16:46:11 +0000
Message-ID: <267983.rc1428858388@nixpkgs.nixlore.dev>
In-Reply-To: <267983.patch.1c22b64fc97f@nixpkgs.nixlore.dev>
References: <267983@nixpkgs.nixlore.dev> <267983.patch.1c22b64fc97f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267983#discussion_r1428858388
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/basic.nix b/nixos/tests/nextcloud/basic.nix
> @@ -13,10 +13,17 @@ in {
> [...]
> +        wantedBy = [ "sysinit.target" ];
> +        before = [ "sysinit.target" ];
> +        unitConfig.DefaultDependencies = false;
> +        serviceConfig.Type = "oneshot";
> +        serviceConfig.RemainAfterExit = true;
> +        script = ''
> +          echo "http://nextcloud/remote.php/dav/files/${adminuser} ${adminuser} ${adminpass}" > /tmp/davfs2-secrets
> +          chmod 600 /tmp/davfs2-secrets

out of scope for this PR but unless the service is using private tmp then this is not that secure
