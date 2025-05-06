From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.acer-wmi-battery: init at 0.1.0-unstable-2025-04-24
Date: Tue, 06 May 2025 16:24:11 +0000
Message-ID: <399159.rc2075841745@nixpkgs.nixlore.dev>
In-Reply-To: <399159.patch.272ca52efa92@nixpkgs.nixlore.dev>
References: <399159@nixpkgs.nixlore.dev> <399159.patch.272ca52efa92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399159#discussion_r2075841745
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/acer-wmi-battery/default.nix b/pkgs/os-specific/linux/acer-wmi-battery/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +    find . -name '*.ko' -exec xz -f {} \;
> +    install -Dm444 -t $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/platform/x86 *.ko.xz
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

remove with lib; as it increases eval times.
