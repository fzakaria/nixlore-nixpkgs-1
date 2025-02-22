From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/acme: Refactor test suite
Date: Sat, 22 Feb 2025 16:17:24 +0000
Message-ID: <378705.rc1966548078@nixpkgs.nixlore.dev>
In-Reply-To: <378705.rc1957205991@nixpkgs.nixlore.dev>
References: <378705@nixpkgs.nixlore.dev> <378705.rc1957205991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378705#discussion_r1966548078
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme/dns01.nix b/nixos/tests/acme/dns01.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +  dnsScript = pkgs.writeShellScript "dns-hook.sh" ''
> +    set -euo pipefail
> +    echo '[INFO]' "[$2]" 'dns-hook.sh' $*
> +    if [ "$1" = "present" ]; then
> +      ${pkgs.curl}/bin/curl --data '{"host": "'"$2"'", "value": "'"$3"'"}' http://dnsserver.test:8055/set-txt
> +    else
> +      ${pkgs.curl}/bin/curl --data '{"host": "'"$2"'"}' http://dnsserver.test:8055/clear-txt

agreed, didn't think of using a heredoc.
