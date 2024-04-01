From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/castopod: updated nixos test and module
Date: Mon, 01 Apr 2024 07:06:40 +0000
Message-ID: <292835.rc1546033817@nixpkgs.nixlore.dev>
In-Reply-To: <292835.patch.1bd3ab39c4f6@nixpkgs.nixlore.dev>
References: <292835@nixpkgs.nixlore.dev> <292835.patch.1bd3ab39c4f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292835#discussion_r1546033817
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/castopod.nix b/nixos/modules/services/web-apps/castopod.nix
> @@ -251,6 +281,7 @@ in
>          extraConfig = ''
>            try_files $uri $uri/ /index.php?$args;
>            index index.php index.html;
> +          client_max_body_size ${toString cfg.maxUploadSize}M;

```suggestion
          client_max_body_size ${cfg.maxUploadSize};
```
