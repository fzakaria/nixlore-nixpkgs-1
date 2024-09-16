From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] disko: depend on nixos-install directly
Date: Mon, 16 Sep 2024 16:54:39 +0000
Message-ID: <342320.rc1761510729@nixpkgs.nixlore.dev>
In-Reply-To: <342320.rc1761345244@nixpkgs.nixlore.dev>
References: <342320@nixpkgs.nixlore.dev> <342320.rc1761345244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342320#discussion_r1761510729
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-install-tools/default.nix b/pkgs/tools/nix/nixos-install-tools/default.nix
> @@ -18,9 +20,8 @@ in
> [...]
>    paths = lib.attrValues {
>      # See nixos/modules/installer/tools/tools.nix
> -    inherit (config.system.build)
> -      nixos-install nixos-generate-config nixos-enter;
> -
> +    inherit (config.system.build) nixos-generate-config;
> +    inherit nixos-install nixos-enter;
>      inherit (config.system.build.manual) nixos-configuration-reference-manpage;

Yes. But release.nix is importing nixos directly instead of using pkgs. So this wouldn't be a blocker.
