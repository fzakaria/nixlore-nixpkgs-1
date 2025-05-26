From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heimdall{,-gui}: modernize and update
Date: Mon, 26 May 2025 23:15:24 +0000
Message-ID: <406611.rc2107912382@nixpkgs.nixlore.dev>
In-Reply-To: <406611.patch.0b9728c853a3@nixpkgs.nixlore.dev>
References: <406611@nixpkgs.nixlore.dev> <406611.patch.0b9728c853a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406611#discussion_r2107912382
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heimdall/package.nix b/pkgs/by-name/he/heimdall/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "DISABLE_FRONTEND" (!enableGUI))
> +  ];
> +
> +  meta = {
> +    broken = enableGUI && !stdenv.hostPlatform.isLinux;
> +    description = "Cross-platform open-source tool suite used to flash firmware onto Samsung mobile devices";

Nittiest of nitpicks, but the mention of "Galaxy" was load bearing here. Mobile devices before the Galaxy line do not use the Odin/Loke protocol for flashing.
