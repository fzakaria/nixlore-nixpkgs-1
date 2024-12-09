From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Mon, 09 Dec 2024 16:14:37 +0000
Message-ID: <347797.rc1876271465@nixpkgs.nixlore.dev>
In-Reply-To: <347797.patch.35af73d1d942@nixpkgs.nixlore.dev>
References: <347797@nixpkgs.nixlore.dev> <347797.patch.35af73d1d942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347797#discussion_r1876271465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vpp.nix b/nixos/tests/vpp.nix
> @@ -0,0 +1,135 @@
> [...]
> +
> +      # wait for router
> +      router.wait_for_unit("vpp-main.service")
> +      router.wait_for_file("/run/vpp/cli.sock")
> +
> +      # make sure VPP initialized correctly
> +      # the sleep is necessary since startupConfig executes *after* the service starts
> +      router.sleep(2)

This could easily fail on hydra. Is it not enough to wait for the socket above?
