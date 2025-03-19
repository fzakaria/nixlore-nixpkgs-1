From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/h2o: enable HTTP/3 via QUIC
Date: Wed, 19 Mar 2025 03:14:50 +0000
Message-ID: <388953.rc2002339950@nixpkgs.nixlore.dev>
In-Reply-To: <388953.rc2001498124@nixpkgs.nixlore.dev>
References: <388953@nixpkgs.nixlore.dev> <388953.rc2001498124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388953#discussion_r2002339950
X-GitHub-Login: toastal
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

I suppose you could leave an WARNING in the documentation for `openFirewall`, & aggregate the ports, but this also assumes that you aren’t using like `127.0.0.1:5555` somewhere in the config to be hosted only internally to localhost, so you would have to do checks that see if you are actually trying to broadcast these ports? & then would you parse the `hosts` file & ask the DNS resolver too to see if the domain is pointing to loopback or not?
