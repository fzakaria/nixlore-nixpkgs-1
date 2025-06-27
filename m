From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: nixos/openthread-border-router
Date: Fri, 27 Jun 2025 13:39:12 +0000
Message-ID: <417435.rc2172071607@nixpkgs.nixlore.dev>
In-Reply-To: <417435.patch.5b7f9958a9d0@nixpkgs.nixlore.dev>
References: <417435@nixpkgs.nixlore.dev> <417435.patch.5b7f9958a9d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417435#discussion_r2172071607
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +    "-DOT_DNS_CLIENT=ON"
> +    "-DOT_DNSSD_SERVER=ON"
> +    "-DOT_DNSSD_DISCOVERY_PROXY=ON"
> +    
> +    "-DOT_PLATFORM_DNSSD=ON"
> +    "-DOT_TREL=ON"
> +    #    "-DOT_TREL_MANAGE_DNSSD=ON"
> +    "-DOT_DNS_UPSTREAM_QUERY=ON"

A lot of the `OT_` defines are set in [third_party/openthread/CMakeLists.txt](https://github.com/openthread/ot-br-posix/blob/main/third_party/openthread/CMakeLists.txt#L29-L76) and some are copied from their `OTBR_` variant.

- `OT_DNS_CLIENT` is always on
- `OT_DNSSD_SERVER` is set to `${OTBR_DNSSD_DISCOVERY_PROXY}`  
- `OT_DNS_UPSTREAM_QUERY` is set to `${OTBR_DNS_UPSTREAM_QUERY}`
- `OT_PLATFORM_DNSSD` is set to `${OTBR_DNSSD_PLAT}`
- `OT_DNS_UPSTREAM_QUERY` is set to `${OTBR_DNS_UPSTREAM_QUERY}`
