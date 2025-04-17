From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polymc-unwrapped: init at 7.0, polymc: init at 7.0
Date: Thu, 17 Apr 2025 04:26:19 +0000
Message-ID: <369915.rc2048208176@nixpkgs.nixlore.dev>
In-Reply-To: <369915.rc2009001039@nixpkgs.nixlore.dev>
References: <369915@nixpkgs.nixlore.dev> <369915.rc2009001039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369915#discussion_r2048208176
X-GitHub-Login: getchoo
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

> There’s no "circumvention device" under 17 U.S.C. §1201 here; the launcher merely skips an account check, and Mojang itself serves the client archives over plain HTTP with zero authentication.

The mention of the DMCA was only an example, not an accusation against this launcher. The Foundation would be more-so on the hook for violating the EULA by "let[ting] other people get access to [to Minecraft] in a way that is unfair or unreasonable", among other things

> And no mainstream package manager does that.

A good few do, actually. Fedora is probably the best example, with it not packaging `libdvdcss` at all and creating unencumbered variants of many packages -- mainly due to the project being in American jurisdiction and popular enough to attract potential patent trolls, overzealous companies, etc.

Hopefully Nixpkgs will never need to be as strict, but this is something I've always been curious as the project got larger
