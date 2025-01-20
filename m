From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nebula: add CAP_NET_BIND_SERVICE when lighthouse node serves DNS
Date: Mon, 20 Jan 2025 00:15:30 +0000
Message-ID: <353665.rc1921667618@nixpkgs.nixlore.dev>
In-Reply-To: <353665.patch.a247dd229ae4@nixpkgs.nixlore.dev>
References: <353665@nixpkgs.nixlore.dev> <353665.patch.a247dd229ae4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353665#discussion_r1921667618
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nebula.nix b/nixos/tests/nebula.nix
> @@ -338,6 +349,8 @@ import ./make-test-python.nix (
>          # allowAny can ping the lighthouse, but not allowFromLighthouse because of its inbound firewall
>          allowAny.succeed("ping -c3 10.0.100.1")
>          allowAny.fail("ping -c3 10.0.100.3")
> +        # allowAny can also resolve DNS on lighthouse
> +        allowAny.succeed("dig @10.0.100.1 allowToLighthouse")

`dig` returns 0 if there's a NXDOMAIN. Recommend `dig @10.0.100.1 allowToLighthouse | grep -E 'allowToLighthouse\.\s+[0-9]+\s+IN\s+A\s+10\.0\.100\.4'` (at least, I think that's how it will respond)
