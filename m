From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xpad-noone: init
Date: Sat, 15 Mar 2025 10:02:55 +0000
Message-ID: <389752.rc1996708686@nixpkgs.nixlore.dev>
In-Reply-To: <389752.patch.d33b0f613baf@nixpkgs.nixlore.dev>
References: <389752@nixpkgs.nixlore.dev> <389752.patch.d33b0f613baf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389752#discussion_r1996708686
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/xpad-noone/default.nix b/pkgs/os-specific/linux/xpad-noone/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/medusalix/xpad-noone";
> +    description = "Xpad driver from the Linux kernel with support for Xbox One controllers removed";
> +    license = with licenses; [
> +      gpl2Only
> +    ];
> +    maintainers = with maintainers; [ Cryolitia ];
> +    platforms = [ "x86_64-linux" ];

```suggestion
    platforms = [ "x86_64-linux" ];
    broken = kernel.kernelOlder "5.15";
```
