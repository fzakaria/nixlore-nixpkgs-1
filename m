From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heimdall{,-gui}: modernize and update
Date: Tue, 27 May 2025 08:06:09 +0000
Message-ID: <406611.rc2108516953@nixpkgs.nixlore.dev>
In-Reply-To: <406611.rc2107908067@nixpkgs.nixlore.dev>
References: <406611@nixpkgs.nixlore.dev> <406611.rc2107908067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406611#discussion_r2108516953
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heimdall/package.nix b/pkgs/by-name/he/heimdall/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  '';
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "DISABLE_FRONTEND" (!enableGUI))
> +  ];
> +
> +  meta = {
> +    broken = enableGUI && !stdenv.hostPlatform.isLinux;

I tested Windows build without GUI with real hardware, qtbase is marked as broken on Windows
idk about macos
