From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heimdall{,-gui}: modernize and update
Date: Thu, 22 May 2025 08:33:11 +0000
Message-ID: <406611.rc2101967048@nixpkgs.nixlore.dev>
In-Reply-To: <406611.rc2094232607@nixpkgs.nixlore.dev>
References: <406611@nixpkgs.nixlore.dev> <406611.rc2094232607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406611#discussion_r2101967048
X-GitHub-Login: surfaceflinger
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

fair enough
