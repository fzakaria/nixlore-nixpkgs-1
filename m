From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/mopidy: test & cleanup
Date: Mon, 18 Nov 2024 23:00:36 +0000
Message-ID: <356021.rc1847390322@nixpkgs.nixlore.dev>
In-Reply-To: <356021.rc1844161614@nixpkgs.nixlore.dev>
References: <356021@nixpkgs.nixlore.dev> <356021.rc1844161614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356021#discussion_r1847390322
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mopidy.nix b/nixos/modules/services/audio/mopidy.nix
> @@ -1,23 +1,19 @@
> [...]
> -    name = "mopidy-with-extensions-${mopidy.version}";
> -    paths = closePropagation cfg.extensionPackages;
> -    pathsToLink = [ "/${mopidyPackages.python.sitePackages}" ];
> -    nativeBuildInputs = [ makeWrapper ];
> +  mopidyEnv = pkgs.buildEnv {
> +    name = "mopidy-with-extensions-${cfg.package.version}";
> +    paths = lib.closePropagation cfg.extensionPackages;
> +    pathsToLink = [ "/${pkgs.mopidyPackages.python.sitePackages}" ];

what i want to prevent is something like this (which could solve it): https://github.com/NixOS/nixpkgs/blob/nixos-24.05/nixos/modules/virtualisation/qemu-vm.nix#L668

can we assert that somehow?

i will ask around in the matrix-room for some suggestions.
