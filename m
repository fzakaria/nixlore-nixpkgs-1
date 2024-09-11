From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslogng: add option to enable grpc module
Date: Wed, 11 Sep 2024 11:25:58 +0000
Message-ID: <341055.c2343368261@nixpkgs.nixlore.dev>
In-Reply-To: <341055@nixpkgs.nixlore.dev>
References: <341055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341055#issuecomment-2343368261
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you the quick response, my configuration for syslog-ng (as a receiver that forwards to loki) is at the moment:

```nix
services.syslog-ng = {
    enable = true;
    package = pkgs.syslogng.overrideAttrs (
      final: prev: {
        configureFlags = prev.configureFlags ++ [ "--enable-grpc" ];
        buildInputs = prev.buildInputs ++ [
          pkgs.protobuf
          pkgs.grpc
        ];
      }
    );

    extraConfig = ''
      options {
        log_fifo_size (1000);
        ts-format(iso);
        keep_hostname (yes);
        use_dns(yes);
        dns-cache-size(2000);
        dns-cache-expire(87600);
        use_fqdn(yes);
      };

      source tcp_network {
        network(
          ip("0.0.0.0")
          transport("tcp")
          port(514)
        );
      };

      source local {
        file("/proc/kmsg");
        internal();
        system();
      };

      source udp_network {
        network(
          ip("0.0.0.0")
          transport("udp")
          port(514)
        );
      };

      log {
        source(udp_network);
        source(local);
        source(tcp_network);
        destination(d_loki);
      };

      destination d_loki {
        loki(
          url("127.0.0.1:3101")
          labels(
            "app" => "$PROGRAM",
            "host" => "$HOST",
          )

          workers(4)
          batch-timeout(10000)
          batch-lines(1000)
        );
      };
    '';
  };
```

The package override effectively provides you with the same changes as this PR, when `withGrpc = true`.

For reproducing this, it should be noted that, contrary to the syslog-ng documentation, you need the grpc endpoint for the `loki(url(...))` option.

In my case, this is `127.0.0.1:3001`, which is defined by `server.grpc-listen-address` and `server.grpc-listen-port`:

```nix
services.loki.configuration.server. = {
    grpc_listen_address = "127.0.0.1";
    grpc_listen_port = 3101;
};
```
