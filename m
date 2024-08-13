From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-tmpfiles: add initrd support
Date: Tue, 13 Aug 2024 00:10:36 +0000
Message-ID: <307528.rc1714492267@nixpkgs.nixlore.dev>
In-Reply-To: <307528.patch.8dd369f52441@nixpkgs.nixlore.dev>
References: <307528@nixpkgs.nixlore.dev> <307528.patch.8dd369f52441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307528#discussion_r1714492267
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
> @@ -254,5 +276,62 @@ in
>        "R! /nix/var/nix/gcroots/tmp           -    -    -    - -"
>        "R! /nix/var/nix/temproots             -    -    -    - -"
>      ];
> +
> +    boot.initrd.systemd = {
> +      additionalUpstreamUnits = [

Something we've neglected to add so far has been `systemd-tmpfiles-setup-dev-early.service`, so now would be a good time to do that.
