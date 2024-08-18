From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nextcloud: add recognize app
Date: Sun, 18 Aug 2024 12:15:11 +0000
Message-ID: <333545.rc1720963430@nixpkgs.nixlore.dev>
In-Reply-To: <333545@nixpkgs.nixlore.dev>
References: <333545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333545#discussion_r1720963430
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/adapted/nextcloud-app-recognize.nix b/pkgs/servers/nextcloud/packages/adapted/nextcloud-app-recognize.nix
> @@ -0,0 +1,51 @@
> [...]
> +    })
> +  ];
> +
> +  unpackPhase = ''
> +    tar -xzpf "${builtins.elemAt srcs 0}" recognize;
> +    tar -xzpf "${builtins.elemAt srcs 1}" recognize-${version}/models;
> +    mv recognize-${version}/models recognize
> +    sed -i "/'node_binary'/s:'""':'${nodejs}/bin/node':" recognize/lib/Service/SettingsService.php

Please use substituteInPlace
