From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ouroboros: init at 0.20.1
Date: Mon, 13 Nov 2023 22:52:23 +0000
Message-ID: <267080.rc1391787850@nixpkgs.nixlore.dev>
In-Reply-To: <267080.patch.76652adb6d52@nixpkgs.nixlore.dev>
References: <267080@nixpkgs.nixlore.dev> <267080.patch.76652adb6d52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267080#discussion_r1391787850
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ouroboros/default.nix b/pkgs/applications/networking/ouroboros/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +  cmakeFlags = [ "-DSYSTEMD_UNITDIR=${placeholder "out"}/etc/systemd/system" ];
> +  meta = {
> +    description = "A future network prototype descended from RINA";
> +    homepage = "https://ouroboros.rocks/";
> +    license = with lib.licenses; [
> +      lgpl21 # library
> +      gpl2 # daemons

Both of these attributes are deprecated due to their vagueness. Please clarify if it's `lgpl21Only` or `lgpl21Plus`, `gpl2Only` or `gpl2Plus`.
