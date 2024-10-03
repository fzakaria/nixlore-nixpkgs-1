From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: Fix shellcheck issues
Date: Thu, 03 Oct 2024 10:33:26 +0000
Message-ID: <346131.rc1785998309@nixpkgs.nixlore.dev>
In-Reply-To: <346131.patch.cc28f2bef5bf@nixpkgs.nixlore.dev>
References: <346131@nixpkgs.nixlore.dev> <346131.patch.cc28f2bef5bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346131#discussion_r1785998309
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -157,9 +159,11 @@ let
>        # Kill signal handling means systemd-nspawn will pass a system-halt signal
>        # to the container systemd when it receives SIGTERM for container shutdown;
>        # containerInit and stage2 have to handle this as well.
> +      # TODO: fix shellcheck issue properly
> +      # shellcheck disable=SC2086

Yeah this is the fun part isn't it.
