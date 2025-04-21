From: "orvitpng" <orvitpng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polymc-unwrapped: init at 7.0, polymc: init at 7.0
Date: Mon, 21 Apr 2025 03:32:48 +0000
Message-ID: <369915.rc2051913146@nixpkgs.nixlore.dev>
In-Reply-To: <369915.rc2009001039@nixpkgs.nixlore.dev>
References: <369915@nixpkgs.nixlore.dev> <369915.rc2009001039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369915#discussion_r2051913146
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

> In the case of yt-dlp, the user is breaking the terms of service, not the software.

I'm not sure how you mean. With `yt-dlp`, you give it a YouTube link and effectively say "I want this video." In the backend, it has a hack explicitly written for the purpose of extracting video segments from `youtube.com`. It is a cat and mouse game, an older version of `yt-dlp` won't work for you because it is constantly being patched and fixed.

So in that case, the software is actively finding ways to circumvent DRM. YouTube disallows downloading their content and actively pursues methods to stop it from happening. On the other hand, you have this, where all it does is remove an `if` statement checking if you have a valid account connected. Keep in mind, the actual game has already been downloaded and installed on the system. There is no access control circumvention like in `yt-dlp`.
