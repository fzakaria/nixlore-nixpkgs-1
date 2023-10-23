From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild: fix --install-bootloader flag with systemd-run
Date: Mon, 23 Oct 2023 11:40:09 +0000
Message-ID: <262724.rc1368527149@nixpkgs.nixlore.dev>
In-Reply-To: <262724.rc1368466140@nixpkgs.nixlore.dev>
References: <262724@nixpkgs.nixlore.dev> <262724.rc1368466140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262724#discussion_r1368527149
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-rebuild-install-bootloader.nix b/nixos/tests/nixos-rebuild-install-bootloader.nix
> @@ -0,0 +1,73 @@
> [...]
> +        hashed-mirrors = null;
> +        connect-timeout = 1;
> +      };
> +
> +      system.includeBuildDependencies = true;
> +
> +      system.extraDependencies = [
> +        # Not part of the initial build apparently?

I added the `virtualisation.useBootLoader = true`.
