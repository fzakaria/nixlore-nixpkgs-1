From: "mtlynch" <mtlynch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fusion: init at 0.8.9
Date: Tue, 24 Dec 2024 01:28:58 +0000
Message-ID: <353616.rc1896265759@nixpkgs.nixlore.dev>
In-Reply-To: <353616.patch.ac7ebadd11a3@nixpkgs.nixlore.dev>
References: <353616@nixpkgs.nixlore.dev> <353616.patch.ac7ebadd11a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353616#discussion_r1896265759
X-GitHub-Login: mtlynch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/fusion.nix b/nixos/modules/services/web-apps/fusion.nix
> @@ -0,0 +1,144 @@
> [...]
> +        RootDirectoryStartOnly = true;
> +
> +        BindReadOnlyPaths =
> +          [ builtins.storeDir ]
> +          ++ lib.optionals (cfg.tls != null) [
> +            cfg.tls.cert
> +            cfg.tls.key
> +          ];

Thanks for packaging this, @pluiedev!

I tested this on my system, and the systemd hardening seems to prevent fusion from making outbound HTTP connections to RSS feeds.

I was able to fix it by adding this:

```nix
      BindReadOnlyPaths = [
        builtins.storeDir
        "/etc/ssl/certs"
        "/etc/resolv.conf"
        "/etc/nsswitch.conf"
        "/etc/hosts"
        "${pkgs.fusion}"
        "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt"
      ] ++ lib.optionals (cfg.tls != null) [
            cfg.tls.cert
            cfg.tls.key
          ];
      Environment = [
        "SSL_CERT_FILE=${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt"
        "NIX_SSL_CERT_FILE=${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt"
      ];
```
