From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] TLS Support for Bacula
Date: Wed, 28 Feb 2024 23:03:03 +0000
Message-ID: <292025.rc1506778840@nixpkgs.nixlore.dev>
In-Reply-To: <292025.patch.2af073f71605@nixpkgs.nixlore.dev>
References: <292025@nixpkgs.nixlore.dev> <292025.patch.2af073f71605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292025#discussion_r1506778840
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bacula.nix b/nixos/modules/services/backup/bacula.nix
> @@ -4,11 +4,36 @@
> [...]
> +      (
> +      [''TLS Enable = yes;'']
> +      ++ optional (tls_cfg.require != null) ''TLS Require = ${yes_no tls_cfg.require};''
> +      ++ optional (tls_cfg.certificate != null) ''TLS Certificate = "${tls_cfg.certificate}";''
> +      ++ [''TLS Key = "${tls_cfg.key}";'']
> +      ++ optional (tls_cfg.verifyPeer != null) ''TLS Verify Peer = ${yes_no tls_cfg.verifyPeer};''
> +      ++ optional (tls_cfg.allowedCN != [ ]) ''TLS Allowed CN = ${concatStringsSep " " (tls_cfg.allowedCN)};''
> +      ++ optional (tls_cfg.caCertificateFile != null) ''TLS CA Certificate File = "${tls_cfg.caCertificateFile}";''

In most of those we also do not need double single quotes
