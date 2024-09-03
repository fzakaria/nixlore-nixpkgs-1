From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: support dm-verity
Date: Tue, 03 Sep 2024 15:50:39 +0000
Message-ID: <336983.rc1742304110@nixpkgs.nixlore.dev>
In-Reply-To: <336983.patch.d0213a75e0ac@nixpkgs.nixlore.dev>
References: <336983@nixpkgs.nixlore.dev> <336983.patch.d0213a75e0ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336983#discussion_r1742304110
X-GitHub-Login: philiptaron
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

https://github.com/NixOS/nixpkgs/pull/244907

That's a lot of commentary 👀
