From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Mon, 30 Jun 2025 07:13:17 +0000
Message-ID: <411958.rc2174384757@nixpkgs.nixlore.dev>
In-Reply-To: <411958.rc2174361722@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev> <411958.rc2174361722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#discussion_r2174384757
X-GitHub-Login: wolfgangwalther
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

Well, as I said, maybe it's fine. If it never causes problems, we might not need to make it configurable.

Instead of `stdenv'.hostPlatform.isLinux` it might still be better to say something like `lib.meta.availableOn stdenv'.hostPlatform numactl`, for both liburing and numactl?

(this would still allow to disable it automatically if it's marked broken under some conditions for example)
