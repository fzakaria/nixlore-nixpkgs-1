From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/h2o: enable HTTP/3 via QUIC
Date: Tue, 11 Mar 2025 11:15:32 +0000
Message-ID: <388953.rc1989008738@nixpkgs.nixlore.dev>
In-Reply-To: <388953.patch.75545814743d@nixpkgs.nixlore.dev>
References: <388953@nixpkgs.nixlore.dev> <388953.patch.75545814743d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388953#discussion_r1989008738
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-servers/h2o/basic.nix b/nixos/tests/web-servers/h2o/basic.nix
> @@ -102,6 +109,9 @@ import ../../make-test-python.nix (
>                HTTP
>                TLS
>              ];
> +            firewall.allowedUDPPorts = with port; [
> +              TLS

remove the with and use `port.TLS`
