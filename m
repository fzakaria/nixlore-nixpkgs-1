From: "outfoxxed" <outfoxxed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acpid: refactor and add initrd support
Date: Tue, 09 Jan 2024 21:57:11 +0000
Message-ID: <277898.rc1446658386@nixpkgs.nixlore.dev>
In-Reply-To: <277898.rc1446646910@nixpkgs.nixlore.dev>
References: <277898@nixpkgs.nixlore.dev> <277898.rc1446646910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277898#discussion_r1446658386
X-GitHub-Login: outfoxxed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/acpid.nix b/nixos/modules/services/hardware/acpid.nix
> @@ -3,153 +3,189 @@
> [...]
> +  mkConfig = cfg: mkIf cfg.enable {
>      systemd.services.acpid = {
>        description = "ACPI Daemon";
>        documentation = [ "man:acpid(8)" ];
>  
> -      wantedBy = [ "multi-user.target" ];
> +      # Acpid requires /var/run to exist but dosen't create it, and no systemd service seems to create it either.
> +      # Note this is only a problem for stage1.

Patch what here? Making acpid create or link `/var/run` seems out of scope imo.
