From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/h2o: enable HTTP/3 via QUIC
Date: Wed, 19 Mar 2025 03:05:29 +0000
Message-ID: <388953.rc2002334236@nixpkgs.nixlore.dev>
In-Reply-To: <388953.rc2001498124@nixpkgs.nixlore.dev>
References: <388953@nixpkgs.nixlore.dev> <388953.rc2001498124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388953#discussion_r2002334236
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

This can get complicated since it isn’t just a given that you are opening on 80 & 443. You could aggregate the hosts that have a port added to their `listen` module option section, but nothing prevents folks from manually adding config for the ports that can come in like 3 different flavors + QUIC config. Meaning you could only do this by trying to traverse the *output*, not *input* for the configuration YAML & all its possible forms for `listen`. I’m not sure it’s worth it unless you have `openFirewallForPortsSetInModuleOptionsOnly = true;` to make it easy/simple, but the ‘obvious’ variable name shows the issue.
