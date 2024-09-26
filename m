From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding crab hole
Date: Thu, 26 Sep 2024 15:18:12 +0000
Message-ID: <341598.rc1777302512@nixpkgs.nixlore.dev>
In-Reply-To: <341598.patch.bd4a6b9aaec4@nixpkgs.nixlore.dev>
References: <341598@nixpkgs.nixlore.dev> <341598.patch.bd4a6b9aaec4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341598#discussion_r1777302512
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/crab-hole.md b/nixos/modules/services/networking/crab-hole.md
> @@ -0,0 +1,210 @@
> [...]
> +### Permission Error {#module-services-crab-hole-permission-error}
> +It can happen that the created certificates for TLS, HTTPS or QUIC are owned by another user or group.
> +For ACME for example this would be `acme:acme`.
> +To give the crab-hole service access to these files, the service user can be added to the group which owns the certificate.
> +For ACME for example:
> +```nix
> +{
> +  users.users."${config.services.crab-hole.user}".extraGroups = [ "acme" ];

This should work with DynamicUser without adding user and group manually:
```suggestion
  systemd.services.crab-hole.serviceConfig.SupplementaryGroups = "acme";
```
