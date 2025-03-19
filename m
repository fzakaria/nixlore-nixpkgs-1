From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/h2o: enable HTTP/3 via QUIC
Date: Wed, 19 Mar 2025 03:20:41 +0000
Message-ID: <388953.rc2002343561@nixpkgs.nixlore.dev>
In-Reply-To: <388953.rc2001498124@nixpkgs.nixlore.dev>
References: <388953@nixpkgs.nixlore.dev> <388953.rc2001498124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388953#discussion_r2002343561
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

I also suppose you could add a new virtual-host-option-only variable like `services.h2o.hosts."foo.bar".listen.openFirewall = true;` but this just seems unnecessary & I don’t see this in the other HTTP servers/reverse proxies.
