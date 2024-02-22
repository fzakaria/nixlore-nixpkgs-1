From: "pimvanpelt" <pimvanpelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rudimentary support of VPP
Date: Thu, 22 Feb 2024 09:54:36 +0000
Message-ID: <290529.rc1498971046@nixpkgs.nixlore.dev>
In-Reply-To: <290529.patch.e1c90df4185a@nixpkgs.nixlore.dev>
References: <290529@nixpkgs.nixlore.dev> <290529.patch.e1c90df4185a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290529#discussion_r1498971046
X-GitHub-Login: pimvanpelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vpp.nix b/nixos/tests/vpp.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  testScript = ''
> +    start_all()
> +    node.wait_for_unit("multi-user.target")
> +    node.wait_for_unit("vpp.service")
> +    node.succeed("vppctl show version | grep -i nixos")
> +    node.succeed("vppctl show interface | grep -i local0")

since `local0` always exists, this test will never fail.
If VPP is not up, the test on line 35 fails. 
I think this line is redundant.
