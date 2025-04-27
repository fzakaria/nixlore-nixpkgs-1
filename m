From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fleet: init at 4.67.1
Date: Sun, 27 Apr 2025 04:05:16 +0000
Message-ID: <402092.rc2061998197@nixpkgs.nixlore.dev>
In-Reply-To: <402092.rc2061575573@nixpkgs.nixlore.dev>
References: <402092@nixpkgs.nixlore.dev> <402092.rc2061575573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402092#discussion_r2061998197
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fleet/package.nix b/pkgs/by-name/fl/fleet/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    "-X github.com/fleetdm/fleet/v4/server/version.version=${finalAttrs.version}"
> +  ];
> +
> +  nativeCheckInputs = [
> +    writableTmpDirAsHomeHook
> +  ];
> +
> +  nativeInstallCheckInputs = [

buildGoModule runs checks by default, so doCheck is actually unnecessary
