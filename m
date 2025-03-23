From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Sun, 23 Mar 2025 20:00:10 +0000
Message-ID: <347797.rc2009214006@nixpkgs.nixlore.dev>
In-Reply-To: <347797.rc1876271465@nixpkgs.nixlore.dev>
References: <347797@nixpkgs.nixlore.dev> <347797.rc1876271465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347797#discussion_r2009214006
X-GitHub-Login: Kamillaova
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

I think it's better to wait until the first command below is executed successfully, with a repeat delay of 1s for each attempt and a limit on repetition count, like 10.
