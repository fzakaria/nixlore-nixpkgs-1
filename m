From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: support `systemd-veritysetup-generator`
Date: Wed, 24 Apr 2024 09:06:50 +0000
Message-ID: <305999.rc1577554822@nixpkgs.nixlore.dev>
In-Reply-To: <305999.rc1577509681@nixpkgs.nixlore.dev>
References: <305999@nixpkgs.nixlore.dev> <305999.rc1577509681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305999#discussion_r1577554822
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/verity-protected-root.nix b/nixos/tests/verity-protected-root.nix
> @@ -0,0 +1,226 @@
> [...]
> +    environment.systemPackages = with pkgs; [ cryptsetup ];
> +
> +    boot.initrd = {
> +      kernelModules = [ "overlay" ];
> +      supportedFilesystems = [ "erofs" ];
> +
> +      # This adds some udev rules that are required for dm-verity to work.
> +      services.lvm.enable = true;

Yeah, I agree. But looking around, I think it's uncommon to have modules enable things in other modules. Is there some kind of agreement around this?
