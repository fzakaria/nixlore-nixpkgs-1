From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pingvin-share: init at 0.29.0
Date: Wed, 26 Jun 2024 17:44:09 +0000
Message-ID: <287565.rc1655289371@nixpkgs.nixlore.dev>
In-Reply-To: <287565.patch.924437f5de26@nixpkgs.nixlore.dev>
References: <287565@nixpkgs.nixlore.dev> <287565.patch.924437f5de26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287565#discussion_r1655289371
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pingvin-share.nix b/nixos/modules/services/web-apps/pingvin-share.nix
> @@ -0,0 +1,199 @@
> [...]
> +
> +    systemd.services.pingvin-share-backend = {
> +      description = "Backend service of Pingvin Share, a self-hosted file sharing platform.";
> +
> +      wantedBy = [ "multi-user.target" "pingvin-share-frontend.service" ];
> +      wants = [ "network-online.target" ];
> +      before = [ "pingvin-share-frontend.service" ];
> +      after = [ "network.target" ];

```suggestion
      wantedBy = [ "multi-user.target" "pingvin-share-frontend.service" ];
      before = [ "pingvin-share-frontend.service" ];
      after = [ "network.target" "network-online.target" ];
      wants = [ "network-online.target" ];
```
