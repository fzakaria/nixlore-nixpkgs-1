From: "orvitpng" <orvitpng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polymc-unwrapped: init at 7.0, polymc: init at 7.0
Date: Thu, 17 Apr 2025 21:12:49 +0000
Message-ID: <369915.rc2049658279@nixpkgs.nixlore.dev>
In-Reply-To: <369915.rc2009001039@nixpkgs.nixlore.dev>
References: <369915@nixpkgs.nixlore.dev> <369915.rc2009001039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369915#discussion_r2049658279
X-GitHub-Login: orvitpng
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

> All it does is download video content from a webpage

This is not correct. `yt-dlp` has various backends for different websites in order to download protected videos or content that is not upfront provided in file format. This breaks the Terms of Service on almost every platform where a specific backend is created. For instance, the namesake, YouTube, explicitly disallows this in their [Terms of Service](https://www.youtube.com/t/terms) which states users may not "... download ... any part of the Service or any Content except ... as expressly authorized by the Service ... or with prior written permission from YouTube ...."
