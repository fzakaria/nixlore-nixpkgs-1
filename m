From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird: fix defaults
Date: Thu, 06 Jun 2024 20:38:44 +0000
Message-ID: <314656.rc1630206795@nixpkgs.nixlore.dev>
In-Reply-To: <314656.patch.85280977d17d@nixpkgs.nixlore.dev>
References: <314656@nixpkgs.nixlore.dev> <314656.patch.85280977d17d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314656#discussion_r1630206795
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/coturn.nix b/nixos/modules/services/networking/netbird/coturn.nix
> @@ -142,7 +143,7 @@ in
>            ];
>          });
>  
> -      security.acme.certs.${cfg.domain}.postRun = optionalString cfg.useAcmeCertificates "systemctl restart coturn.service";
> +      security.acme.certs = mkIf cfg.useAcmeCertificates {${cfg.domain}.postRun = "systemctl restart coturn.service";};

```suggestion
      security.acme.certs = mkIf cfg.useAcmeCertificates {
        ${cfg.domain}.postRun = ''
          systemctl restart coturn.service
        '';
      };
```
