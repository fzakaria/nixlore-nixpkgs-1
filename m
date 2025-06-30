From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Mon, 30 Jun 2025 07:02:12 +0000
Message-ID: <411958.rc2174367521@nixpkgs.nixlore.dev>
In-Reply-To: <411958.rc2174361722@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev> <411958.rc2174361722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#discussion_r2174367521
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -135,6 +141,9 @@ let
>        olderThan = lib.versionOlder version;
>        lz4Enabled = atLeast "14";
>        zstdEnabled = atLeast "15";
> +      libcurlEnabled = atLeast "18" && curlSupport;
> +      libnumaEnabled = atLeast "18" && stdenv'.hostPlatform.isLinux;
> +      liburingEnabled = atLeast "18" && stdenv'.hostPlatform.isLinux;

> We will also need to test various other builds like pkgsStatic

While at this, is there a better way to test my builds? I currently do:

`nix build -L --rebuild .#postgresql_18`
