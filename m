From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Mon, 30 Jun 2025 08:56:50 +0000
Message-ID: <411958.rc2174573589@nixpkgs.nixlore.dev>
In-Reply-To: <411958.rc2174361722@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev> <411958.rc2174361722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#discussion_r2174573589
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

`pkgsStatic.postgresql_18` fails with:

```
configure: error: library 'curl' does not provide curl_multi_init
```

It seems like you have already stumbled upon this:

https://www.postgresql.org/message-id/487dacec-6d8d-46c0-a36f-d5b8c81a56f1%40technowledgy.de

If there's no fix for it, then I'll just disable curl support on static builds.
