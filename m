From: "msrd0" <msrd0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding crab hole
Date: Wed, 27 Nov 2024 20:11:02 +0000
Message-ID: <341598.rc1861198892@nixpkgs.nixlore.dev>
In-Reply-To: <341598.rc1859042623@nixpkgs.nixlore.dev>
References: <341598@nixpkgs.nixlore.dev> <341598.rc1859042623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341598#discussion_r1861198892
X-GitHub-Login: msrd0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/crab-hole.nix b/nixos/modules/services/networking/crab-hole.nix
> @@ -0,0 +1,230 @@
> [...]
> +                }
> +              );
> +            };
> +
> +            upstream = {
> +              options = lib.mkOption {
> +                default = { };
> +                description = "Set resolover options. For a full list see https://docs.rs/trust-dns-resolver/0.23.0/trust_dns_resolver/config/struct.ResolverOpts.html";

Given that crab-hole depends on a specific version of hickory-dns, currently 0.24, I would suggest to replace this link with <https://docs.rs/hickory-resolver/0.24/hickory_resolver/config/struct.ResolverOpts.html>. I don't think using `latest` would be a good idea since the options can change in newer version of hickory-dns before crab-hole updates to that version of hickory-dns. That of course means that the link might need updating with new releases of crab-hole, and at least we've failed to do that in our own readme where this link probably comes from :see_no_evil:
