From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/acme: Refactor test suite
Date: Sat, 15 Feb 2025 23:02:56 +0000
Message-ID: <378705.rc1957205991@nixpkgs.nixlore.dev>
In-Reply-To: <378705.patch.229640ed3a1d@nixpkgs.nixlore.dev>
References: <378705@nixpkgs.nixlore.dev> <378705.patch.229640ed3a1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378705#discussion_r1957205991
X-GitHub-Login: ThinkChaos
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

We could avoid quote hell using a where-doc, though I'm not sure that's actually much better. Do what you feel is best.
```suggestion
      ${pkgs.curl}/bin/curl --data @- http://dnsserver.test:8055/set-txt << EOF
      {"host": "$2", "value": "$3"}
    EOF
    else
      ${pkgs.curl}/bin/curl --data @- http://dnsserver.test:8055/clear-txt << EOF
      {"host": "$2"}
    EOF
```
