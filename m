From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-tmpfiles: add initrd support
Date: Tue, 13 Aug 2024 00:03:17 +0000
Message-ID: <307528.rc1714488961@nixpkgs.nixlore.dev>
In-Reply-To: <307528.patch.8dd369f52441@nixpkgs.nixlore.dev>
References: <307528@nixpkgs.nixlore.dev> <307528.patch.8dd369f52441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307528#discussion_r1714488961
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
> @@ -254,5 +276,62 @@ in
> [...]
> +        after = [ "initrd-fs.target" ];
> +        before = [
> +          "initrd-nixos-activation.service"
> +          "shutdown.target" "initrd-switch-root.target"
> +        ];
> +        conflicts = [ "shutdown.target" "initrd-switch-root.target" ];
> +        wantedBy = [ "initrd.target" ];
> +        serviceConfig = {

I think you're missing `RemainAfterExit=true`, not that I think it matters much.
