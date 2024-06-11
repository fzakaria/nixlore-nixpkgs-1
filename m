From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minio-exporter: remove
Date: Tue, 11 Jun 2024 20:15:12 +0000
Message-ID: <318841.rc1635429205@nixpkgs.nixlore.dev>
In-Reply-To: <318841.patch.43990c54280c@nixpkgs.nixlore.dev>
References: <318841@nixpkgs.nixlore.dev> <318841.patch.43990c54280c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318841#discussion_r1635429205
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -64,6 +64,9 @@
>    services.portunus.ldap.package = pkgs.openldap.override { libxcrypt = pkgs.libxcrypt-legacy; };
>    ```
>  
> +- The `services.prometheus.exporters.minio` option has been removed, as it's upstream implementation was broken and unmaintained.
> +  Minio now has built-in [Prometheus metrics exposure](https://min.io/docs/minio/linux/operations/monitoring/collect-minio-metrics-using-prometheus.html), which can be used instead.

I wonder if there is a way to enable this declaratively. But it seems it can only be done via mc admin command not via any form of config or environment variable.
