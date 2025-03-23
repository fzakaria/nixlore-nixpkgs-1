From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polymc-unwrapped: init at 7.0, polymc: init at 7.0
Date: Sun, 23 Mar 2025 03:25:09 +0000
Message-ID: <369915.rc2009001039@nixpkgs.nixlore.dev>
In-Reply-To: <369915.patch.36a57b4eb836@nixpkgs.nixlore.dev>
References: <369915@nixpkgs.nixlore.dev> <369915.patch.36a57b4eb836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369915#discussion_r2009001039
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

```suggestion
      (lib.cmakeFeature "Launcher_QT_VERSION_MAJOR" (lib.versions.major kdePackages.qtbase.version))
      (lib.cmakeBool "Launcher_STRICT_DRM" true)
```
We'll probably want to enable this for obvious reasons

Without it, the launcher will allow users to download and play the game without ever verifying if they actually own it. This has been [discussed before](https://github.com/NixOS/nixpkgs/pull/313011#pullrequestreview-2065269956) in regards to other MultiMC-related forks, is in pretty clear violation in Mojang's TOS, and may actually be illegal in some jurisdictions

This launcher may also do things to break the TOS of other services (like Curseforge, as it mentions after the setup wizard), but it seems to properly inform people and isn't really stepping into the territory of legal troubles; this feature does not do that and AFAICT the build option is the only way to toggle it
