From: "JManch" <JManch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] broadcast-box: init at 0-unstable-2025-06-04
Date: Thu, 15 Feb 2024 15:07:50 +0000
Message-ID: <288443.rc1491162890@nixpkgs.nixlore.dev>
In-Reply-To: <288443.rc1490273395@nixpkgs.nixlore.dev>
References: <288443@nixpkgs.nixlore.dev> <288443.rc1490273395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288443#discussion_r1491162890
X-GitHub-Login: JManch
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

Grouping with `http` is a good idea, I'll do that. If I understand the docs correctly, Broadcast Box actually can send WebRTC traffic over TCP with the `TCP_MUX_ADDRESS` variable (which I will add as an option). What do you think about something like:
```
http.listenAddress
http.port

udpMux.port
tcpMux.listenAddress
tcpMux.port
```
That way it clearly differentiates the http vs WebRTC addresses and ports. This would also allow me to add options for `UDP_MUX_PORT_(WHEP|WHIP)` as `udpMux.whep.port` and `udpMux.whip.port`.
