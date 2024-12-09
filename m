From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Mon, 09 Dec 2024 16:15:29 +0000
Message-ID: <347797.rc1876272707@nixpkgs.nixlore.dev>
In-Reply-To: <347797.patch.35af73d1d942@nixpkgs.nixlore.dev>
References: <347797@nixpkgs.nixlore.dev> <347797.patch.35af73d1d942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347797#discussion_r1876272707
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vpp.nix b/nixos/tests/vpp.nix
> @@ -0,0 +1,135 @@
> [...]
> +      # make sure VPP initialized correctly
> +      # the sleep is necessary since startupConfig executes *after* the service starts
> +      router.sleep(2)
> +      router.succeed("vppctl show int addr | grep -A1 vlan1 | grep -q fd01::1/64")
> +      router.succeed("vppctl show int addr | grep -A1 vlan2 | grep -q fd02::1/64")
> +
> +      # wait for server, make sure httpd is reachable
> +      server.wait_for_unit("network.target")

```suggestion
```
https://github.com/NixOS/nixpkgs/blob/e6914ee14cc9ef2221e9ac323c59cab1ae029684/nixos/modules/services/web-servers/apache-httpd/default.nix#L753
