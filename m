From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polymc-unwrapped: init at 7.0, polymc: init at 7.0
Date: Thu, 17 Apr 2025 09:36:27 +0000
Message-ID: <369915.rc2048599903@nixpkgs.nixlore.dev>
In-Reply-To: <369915.rc2009001039@nixpkgs.nixlore.dev>
References: <369915@nixpkgs.nixlore.dev> <369915.rc2009001039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369915#discussion_r2048599903
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc-unwrapped/package.nix b/pkgs/by-name/po/polymc-unwrapped/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +  ] ++ lib.optional gamemodeSupport gamemode.dev;
> +
> +  hardeningEnable = lib.optionals stdenv.hostPlatform.isLinux [ "pie" ];
> +
> +  cmakeFlags =
> +    [
> +      (lib.cmakeFeature "Launcher_BUILD_PLATFORM" "nixpkgs")
> +      (lib.cmakeFeature "Launcher_QT_VERSION_MAJOR" (lib.versions.major kdePackages.qtbase.version))

Here's an idea: Make the DRM CMake flag an overridable boolean input (on by default).

Therefore, you're not giving anyone dirt to throw at you. I'm pretty sure 90% of NixOS users already have minecraft bought anyway, and those who don't will either ask or look at the package source for a solution.


In almost all jurisdictions it's perfectly legal to have pirated copies, but not distribute them. This technicality is what makes torrenting something like S.T.A.L.K.E.R 2 illegal but not downloading the same pirated copy from a filehost (again, due to technicalities in the Torrent protocol vs a download over http or whatever).

Last thing you want is another round of drama like the divide with Anduril's sponsorship.
