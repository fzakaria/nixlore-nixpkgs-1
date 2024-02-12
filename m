From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Mon, 12 Feb 2024 10:41:50 +0000
Message-ID: <287236.rc1486004820@nixpkgs.nixlore.dev>
In-Reply-To: <287236.rc1485899912@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.rc1485899912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1486004820
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -1,171 +1,383 @@
> [...]
> +                  "debug"
> +                  "trace"
> +                ];
> +                default = "info";
> +                description = "log level of this client";
> +              };
> +
> +              firewall.tcp.ports = mkOption {

The idea was to allow opening up firewall for services without having to figure out the interface naming conventions.

Having `config.interface` available makes it "good enough" to use with standard firewall module, so I could remove it.
