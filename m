From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix kmscon module
Date: Sat, 03 Jan 2026 09:26:10 +0000
Message-ID: <391574.rc2658822042@nixpkgs.nixlore.dev>
In-Reply-To: <391574.rc2658681458@nixpkgs.nixlore.dev>
References: <391574@nixpkgs.nixlore.dev> <391574.rc2658681458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391574#discussion_r2658822042
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/getty.nix b/nixos/modules/services/ttys/getty.nix
> @@ -49,6 +49,7 @@ in
>      (mkRemovedOptionModule [ "services" "getty" "serialSpeed" ]
>        ''set non-standard baudrates with `boot.kernelParams` i.e. boot.kernelParams = ["console=ttyS2,1500000"];''
>      )
> +    (import ./kmscon.nix (gettyCmd "--noclear - -- $$TERM"))

is there a way to hide said read-only option?
