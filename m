From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add support for secure boot through sbctl
Date: Tue, 20 May 2025 15:25:17 +0000
Message-ID: <408387.rc2098268161@nixpkgs.nixlore.dev>
In-Reply-To: <408387.patch.d0960e7adda2@nixpkgs.nixlore.dev>
References: <408387@nixpkgs.nixlore.dev> <408387.patch.d0960e7adda2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408387#discussion_r2098268161
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
> @@ -47,6 +50,29 @@ in
> [...]
> +        This requires you to already have generated the keys and enrolled them.
> +      '';
> +    };
> +
> +    testSecureBoot = lib.mkEnableOption null // {
> +      internal = true;
> +      description = ''
> +        DO NOT ENABLE ON REAL SYSTEM

Make it more descriptive, as in why this is needed.
