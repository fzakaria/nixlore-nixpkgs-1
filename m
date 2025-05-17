From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heimdall{,-gui}: modernize and update
Date: Sat, 17 May 2025 23:01:14 +0000
Message-ID: <406611.rc2094232607@nixpkgs.nixlore.dev>
In-Reply-To: <406611.patch.0b9728c853a3@nixpkgs.nixlore.dev>
References: <406611@nixpkgs.nixlore.dev> <406611.patch.0b9728c853a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406611#discussion_r2094232607
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heimdall/package.nix b/pkgs/by-name/he/heimdall/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    (libusb1.override { withStatic = stdenv.hostPlatform.isWindows; })
> +  ] ++ lib.optional enableGUI qt6.qtbase;
> +
> +  postFixup = lib.optional enableGUI ''
> +    # heimdall cli looked up from PATH by gui
> +    wrapProgram $out/bin/heimdall-frontend \
> +      --prefix PATH : $out/bin
> +  '';

Are we sure this is required on v2.2.1? The GUI appears to work just fine for me without this.
