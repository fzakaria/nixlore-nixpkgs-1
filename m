From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/switch-to-configuration: add sysinit-reactivation.target
Date: Wed, 17 Jan 2024 22:05:11 +0000
Message-ID: <271067.rc1456543628@nixpkgs.nixlore.dev>
In-Reply-To: <271067.patch.e6b66f08a532@nixpkgs.nixlore.dev>
References: <271067@nixpkgs.nixlore.dev> <271067.patch.e6b66f08a532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271067#discussion_r1456543628
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
> @@ -150,6 +150,39 @@ in
> [...]
> +    # switch-to-configuration.
> +    #
> +    # This needs to be a separate unit because it does not execute
> +    # systemd-tmpfiles with `--boot` as that is supposed to only be executed
> +    # once at boot time.
> +    #
> +    # Keep this aligned with the upstream `systemd-tmpfiles-setup.service` unit.
> +    systemd.services."systemd-tmpfiles-resetup" = {

Needs a `description`.
