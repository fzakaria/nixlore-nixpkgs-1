From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gotosocial: 0.14.1 -> 0.14.2
Date: Tue, 12 Mar 2024 07:42:11 +0000
Message-ID: <295199.rc1520985821@nixpkgs.nixlore.dev>
In-Reply-To: <295199.patch.b0529146b9cb@nixpkgs.nixlore.dev>
References: <295199@nixpkgs.nixlore.dev> <295199.patch.b0529146b9cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295199#discussion_r1520985821
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/gotosocial.nix b/nixos/tests/web-apps/gotosocial.nix
> @@ -20,6 +20,9 @@
>      machine.wait_for_unit("postgresql.service")
>      machine.wait_for_open_port(8081)
>  
> +    # Ensure we're running the expected version of gotosocial
> +    machine.succeed("curl -sS -f http://localhost:8081/nodeinfo/2.0 | jq '.software.version' | grep -q '^\"${pkgs.gotosocial.version}\"'")

This should go into a separate commit (`nixos/gotosocial: ...`)
