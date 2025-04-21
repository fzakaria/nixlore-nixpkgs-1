From: "orvitpng" <orvitpng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polymc-unwrapped: init at 7.0, polymc: init at 7.0
Date: Mon, 21 Apr 2025 03:43:00 +0000
Message-ID: <369915.rc2051917263@nixpkgs.nixlore.dev>
In-Reply-To: <369915.rc2009001039@nixpkgs.nixlore.dev>
References: <369915@nixpkgs.nixlore.dev> <369915.rc2009001039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369915#discussion_r2051917263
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

Also: I took the time to read Minecraft's EULA and I actually don't think it can be argued that the software without the check would break this license agreement. Below are a few excerpts that *could* be related. I don't think any of these are violated by this software.

> We need all game downloads and updates to come from a source that we authorize.

> However, you must not distribute anything we've made unless we specifically agree to it.

> By 'distribute anything we've made' what we mean is: give copies of our game software or content to anyone else; make commercial use of anything we've made; try to make money from anything we've made; or let other people get access to anything we've made in a way that is unfair or unreasonable.

This last one is the closest I can think of that would apply, but even then it is vague. Specifically, it disallows "let[ting] other people get access to anything we've made in a way that is unfair or unreasonable." It is my opinion that distributing software that taps into unsecured endpoints IS NOT unfair or unreasonable. If the Foundation is still hesitant regarding this, I know a lawyer well and can get a quick opinion on this.

We are not:

- distributing Minecraft;
- modifying or redistributing a Modded Version; or
- hacking or breaching security.
