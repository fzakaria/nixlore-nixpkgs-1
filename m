From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.nvmetcfg: init
Date: Fri, 02 Feb 2024 22:04:59 +0000
Message-ID: <285602.rc1476790337@nixpkgs.nixlore.dev>
In-Reply-To: <285602.patch.ed3e7a5208ec@nixpkgs.nixlore.dev>
References: <285602@nixpkgs.nixlore.dev> <285602.patch.ed3e7a5208ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285602#discussion_r1476790337
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nvmetcfg.nix b/nixos/tests/nvmetcfg.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +    with subtest("Discover and connect to available subsystems"):
> +      client.wait_for_unit("network-online.target")
> +      assert "subnqn:  ${subsystem}" in client.succeed("nvme discover --transport=tcp --traddr=server --trsvcid=8009")
> +      client.succeed("nvme connect-all --transport=tcp --traddr=server --trsvcid=8009")
> +
> +    with subtest("Write to the connected subsystem"):
> +      devices = json.loads(client.succeed("lsblk --nvme --paths --json"))["blockdevices"]

That is a very nice solution!
