From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: support dm-verity
Date: Wed, 04 Sep 2024 08:12:54 +0000
Message-ID: <336983.rc1743275269@nixpkgs.nixlore.dev>
In-Reply-To: <336983.rc1742304110@nixpkgs.nixlore.dev>
References: <336983@nixpkgs.nixlore.dev> <336983.rc1742304110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336983#discussion_r1743275269
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dm-verity.nix b/nixos/tests/dm-verity.nix
> @@ -0,0 +1,239 @@
> [...]
> +      imports = [ "${modulesPath}/image/repart.nix" ];
> +
> +      virtualisation.directBoot.enable = false;
> +      virtualisation.mountHostNixStore = false;
> +      virtualisation.useEFIBoot = true;
> +
> +      # Disable boot loaders, as a UKI is used, which contains systemd-stub.
> +      # TODO(raitobezarius): revisit this when #244907 lands

Here too, I'm not exactly sure about what change you suggest by that (if any) :D
