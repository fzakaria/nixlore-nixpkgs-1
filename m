From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] microcodeAmd-platomav: init at 0-unstable-2025-04-13
Date: Sat, 18 Oct 2025 13:04:46 +0000
Message-ID: <336331.rc2442415670@nixpkgs.nixlore.dev>
In-Reply-To: <336331.patch.1ab8c06144b2@nixpkgs.nixlore.dev>
References: <336331@nixpkgs.nixlore.dev> <336331.patch.1ab8c06144b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336331#discussion_r2442415670
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microcode-amd-platomav/package.nix b/pkgs/by-name/mi/microcode-amd-platomav/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +  passthru = {
> +    updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
> +  };
> +
> +  meta = {
> +    description = "Microcode update image for AMD CPUs from platomav's github";
> +    homepage = "https://github.com/platomav/CPUMicrocodes";
> +    license = lib.licenses.unfreeRedistributableFirmware;

This one is debatable. 

From the repo:

> Disclaimer: All the microcodes below come only from official BIOS/UEFI updates, Intel/AMD Linux Microcode Updates, Linux Distributions, Windows Updates etc which were provided and made public by various manufacturers!

But this doesn't mean they are redistributable.
