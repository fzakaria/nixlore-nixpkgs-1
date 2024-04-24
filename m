From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: support `systemd-veritysetup-generator`
Date: Wed, 24 Apr 2024 08:35:19 +0000
Message-ID: <305999.rc1577509681@nixpkgs.nixlore.dev>
In-Reply-To: <305999.patch.7950d4b85b30@nixpkgs.nixlore.dev>
References: <305999@nixpkgs.nixlore.dev> <305999.patch.7950d4b85b30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305999#discussion_r1577509681
X-GitHub-Login: nikstur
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

I find it odd that you need to enable this yourself. This should be enabled when you enable dm-verity support.
