From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wstunnel: 0.5.1.0 -> 9.6.2
Date: Thu, 13 Jun 2024 00:39:21 +0000
Message-ID: <317840.rc1637308960@nixpkgs.nixlore.dev>
In-Reply-To: <317840.rc1637255882@nixpkgs.nixlore.dev>
References: <317840@nixpkgs.nixlore.dev> <317840.rc1637255882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317840#discussion_r1637308960
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wstunnel.nix b/nixos/modules/services/networking/wstunnel.nix
> @@ -134,59 +123,36 @@ let
> [...]
> -        };
> -      };
> -
> -      enableHTTPS = mkOption {
> -        description = "Enable HTTPS when connecting to the server.";
> -        type = types.bool;
> -        default = true;
> +        type = types.str;

Right now it has at least two protocols:

> <ws[s]|http[s]://wstunnel.server.com[:port]>
          Address of the wstunnel server
          You can either use websocket or http2 as transport protocol. Use websocket if you are unsure.
          Example: For websocket with TLS wss://wstunnel.example.com or without ws://wstunnel.example.com
                   For http2 with TLS https://wstunnel.example.com or without http://wstunnel.example.com
