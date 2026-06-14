From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/synapse: implement more advanced integration test
Date: Sun, 14 Jun 2026 23:28:42 +0000
Message-ID: <400845.rc3410430591@nixpkgs.nixlore.dev>
In-Reply-To: <400845.patch.988d274a1cb5@nixpkgs.nixlore.dev>
References: <400845@nixpkgs.nixlore.dev> <400845.patch.988d274a1cb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400845#discussion_r3410430591
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/rust-federation-tester.nix b/nixos/modules/services/matrix/rust-federation-tester.nix
> @@ -0,0 +1,145 @@
> [...]
> +      ];
> +    };
> +
> +    systemd.services.rust-federation-tester = {
> +      description = "Matrix-Federation-Tester in Rust";
> +      documentation = [ "https://github.com/MTRNord/rust-federation-tester" ];
> +      after = [ "rust-federation-tester-setup.service" ];
> +      requires = [ "rust-federation-tester-setup.service" ];

Since this is a long-running service that may send alerts via email based on health checks that run on interval, the service should be started on system boot and not whenever the first http request arrives at the socket.

Keep the systemd socket, but add some part of this chain as dependency to `multi-user.target` or whatever.
