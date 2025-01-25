From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: fix some substituteAll / replace with replaceVars
Date: Sat, 25 Jan 2025 21:14:57 +0000
Message-ID: <376792.rc1929610726@nixpkgs.nixlore.dev>
In-Reply-To: <376792.patch.1c6126f70919@nixpkgs.nixlore.dev>
References: <376792@nixpkgs.nixlore.dev> <376792.patch.1c6126f70919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376792#discussion_r1929610726
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/tengine/default.nix b/pkgs/servers/http/tengine/default.nix
> @@ -48,17 +48,17 @@ stdenv.mkDerivation rec {
> [...]
> +    ./check-resolv-conf.patch
> +    ../nginx/nix-skip-check-logs-path.patch
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace src/http/ngx_http_core_module.c \
> +      --replace-fail '@nixStoreDir@' "$NIX_STORE" \
> +      --replace-fail '@nixStoreDirLen@' "''${#NIX_STORE}"

The duplication is sad but in the current construction unavoidable.
