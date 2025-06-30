From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Mon, 30 Jun 2025 07:05:51 +0000
Message-ID: <411958.rc2174373099@nixpkgs.nixlore.dev>
In-Reply-To: <411958.rc2174361722@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev> <411958.rc2174361722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#discussion_r2174373099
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

> Also, we might want to do the same with numa and uring and make them configurable that way, but not 100% sure.

The reason I only decided to separate only Curl, is that Curl is a network library and the rest is related to hardware and system support. Although I am always in favor of customization so if the extra code verbosity is okay, I would be fine with having all the new dependencies customizable.
