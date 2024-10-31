From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-firewall-tool: skip ip6tables when IPv6 is disabled
Date: Thu, 31 Oct 2024 19:51:02 +0000
Message-ID: <306068.rc1825089486@nixpkgs.nixlore.dev>
In-Reply-To: <306068.patch.ce99f58a4dad@nixpkgs.nixlore.dev>
References: <306068@nixpkgs.nixlore.dev> <306068.patch.ce99f58a4dad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306068#discussion_r1825089486
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.sh b/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.sh
> @@ -4,8 +4,10 @@ set -euo pipefail
> 
>  ip46tables() {
>    iptables -w "$@"
> -  ip6tables -w "$@"
> 
> +  if [[ $(< /sys/module/ipv6/parameters/disable) != "1" ]]; then

Why not use the same logic as nixos/modules/services/networking/helpers.nix?

```
  ip46tables() {
    iptables -w "$@"
    ${
      lib.optionalString config.networking.enableIPv6 ''
        ip6tables -w "$@"
      ''
    }
  }
```
