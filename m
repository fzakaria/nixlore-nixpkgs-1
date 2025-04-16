From: "orvitpng" <orvitpng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polymc-unwrapped: init at 7.0, polymc: init at 7.0
Date: Wed, 16 Apr 2025 19:35:47 +0000
Message-ID: <369915.rc2047623055@nixpkgs.nixlore.dev>
In-Reply-To: <369915.rc2009001039@nixpkgs.nixlore.dev>
References: <369915@nixpkgs.nixlore.dev> <369915.rc2009001039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369915#discussion_r2047623055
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

I'm fine with adding this if this is absolutely necessary, but I would prefer not to. Mostly based on the premises discussed in the original issue #365781. In the final decision of the steering committee:

> We, the Nix Steering Committee, believe that Nixpkgs can accept the contribution of a PolyMC package, so long as whoever maintains that package abides by our Code of Conduct and values and there are no other reasons for rejection.

I can find no reference of this in the Code of Conduct to DRM circumvention being disallowed as it primarily focuses on interpersonal behavior in the community (which I hope and believe I have followed the standards set forth in).

Further, I feel as though DRM violating software has been something that Nixpkgs has consistently approved of and packaged: yt-dlp pulls all the tricks imaginable and breaks all the EULAs and terms of service of nearly all the platforms it supports, and pretty much anything having to do with physical media or ebook collection has some sort of DRM-adjacent activity. At the end of the day, there is no special thing going on in the background for this but a simple if statement requiring a premium account in the launcher. The content of the game is downloaded the same, and there is no trickery or attempt to conceal the activity from Mojang.

I'd rather package this as closely to what is intended by the team behind it, in the words of Lenny:

> [The team] believe[s] in user freedom, it makes no sense to impose an arbitrary DRM restriction (which generally hurt legitimate users more than anyone else) in a libre software project. The only reason it's even kept as a compile time option is in order to comply with some distribution platforms potentially requiring it to be set.

---

Given all of the above and that I don’t see any CoC or policy conflict with adding PolyMC, I support the PR landing as is.
