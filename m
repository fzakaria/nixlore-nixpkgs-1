From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTests/stardust-xr-server: init
Date: Sat, 16 Nov 2024 09:01:06 +0000
Message-ID: <355256.rc1844940735@nixpkgs.nixlore.dev>
In-Reply-To: <355256.patch.dcd2b6fa163a@nixpkgs.nixlore.dev>
References: <355256@nixpkgs.nixlore.dev> <355256.patch.dcd2b6fa163a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355256#discussion_r1844940735
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/stardust-xr-server.nix b/nixos/tests/stardust-xr-server.nix
> @@ -0,0 +1,173 @@
> [...]
> +        with subtest("Open Monado and StardustXR"):
> +          # Close the Activities view so that Shell can correctly track the focused window.
> +          machine.send_key("esc")
> +          machine.wait_for_unit("monado.service", "${user.name}")
> +          machine.wait_for_unit("stardust-xr-server.service", "${user.name}")
> +          machine.wait_for_unit("flatland.service", "${user.name}")
> +          machine.wait_for_unit("weston-cliptest.service", "${user.name}")
> +          machine.sleep(3)

This might be flaky when built on a busy machine
