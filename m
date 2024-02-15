From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] broadcast-box: init at 0-unstable-2025-06-04
Date: Thu, 15 Feb 2024 01:56:19 +0000
Message-ID: <288443.rc1490273395@nixpkgs.nixlore.dev>
In-Reply-To: <288443.patch.4dbade0a185d@nixpkgs.nixlore.dev>
References: <288443@nixpkgs.nixlore.dev> <288443.patch.4dbade0a185d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288443#discussion_r1490273395
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/broadcast-box.nix b/nixos/modules/services/video/broadcast-box.nix
> @@ -0,0 +1,189 @@
> [...]
> +
> +    tcp.port = mkOption {
> +      type = types.port;
> +      default = 8080;
> +      description = mdDoc ''
> +        TCP Port the HTTP server will listen on.
> +      '';
> +    };

IMHO it would be much easier to understand if `listenAddress` and `tcp.port` would be renamed so that they would include `http` since otherwise users not reading the description carefully might think that:

1. `listenAddress` also applies to the UDP socket
2. TCP can also be used for WebRTC (which is theoretically supported by the protocol but not implemented by broadcast-box)

What do you think about `http.listenAddress` and `http.port`?
