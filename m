From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding crab hole
Date: Tue, 26 Nov 2024 18:22:09 +0000
Message-ID: <341598.rc1859044231@nixpkgs.nixlore.dev>
In-Reply-To: <341598.patch.bd4a6b9aaec4@nixpkgs.nixlore.dev>
References: <341598@nixpkgs.nixlore.dev> <341598.patch.bd4a6b9aaec4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341598#discussion_r1859044231
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/crab-hole.nix b/nixos/modules/services/networking/crab-hole.nix
> @@ -0,0 +1,230 @@
> [...]
> +                        description = "Address of the upstream DNS server";
> +                      };
> +                      tls_dns_name = lib.mkOption {
> +                        type = lib.types.str;
> +                        example = "1dot1dot1dot1.cloudflare-dns.com";
> +                        description = "Domain name of the upstream DNS server";
> +                      };
> +                      trust_nx_responses = lib.mkEnableOption "Whether to trust `NXDOMAIN` responses from upstream nameservers";

The end result would be very strange to read, since `mkEnableOption` already prefixes "Whether to enable"
```suggestion
                      trust_nx_responses = lib.mkEnableOption "" // {
                        description = "Whether to trust `NXDOMAIN` responses from upstream nameservers.";
                      };
```
