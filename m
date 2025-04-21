From: "orvitpng" <orvitpng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polymc-unwrapped: init at 7.0, polymc: init at 7.0
Date: Mon, 21 Apr 2025 19:49:41 +0000
Message-ID: <369915.rc2052918245@nixpkgs.nixlore.dev>
In-Reply-To: <369915.rc2009001039@nixpkgs.nixlore.dev>
References: <369915@nixpkgs.nixlore.dev> <369915.rc2009001039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369915#discussion_r2052918245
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

<blockquote>

I am active and eligible to practice in Texas under the State Bar. I provide what I know with confidence that it is correct to my understanding of intellectual property law, but I guarantee nothing and do not wish to create an attorney-client relationship with the so-called Foundation.

From what I've gathered, the software in question does not itself distribute the contents of the video game and does not obtain the contents of the video game in any questionable manner - as in, it uses the official distribution internet service to down load the video game. At its face, this doesn't seem to be problematic as it is well established in intellectual property law that in order to enforce your rights over a specific property, you must make some semblance of an attempt to protect the property. Think of it in the context of real land ownership, if one does not have a gate or signage warning of private property, you cannot immediately pursue criminal trespass.

So the question then becomes whether or not the official method of access to the video game (i.e. Microsoft's launcher) containing an account check is classified as an access control measure under the DMCA, and if using an alternative access system that fails to include this is therefore a circumvention of that technological measure. There is very little precedent in the courts for this and it is challenging to confidently classify this action using the text within the DMCA, but I think there might be just enough to make a reasonable assertion here.

Critically, courts have been reluctant to stretch the scope of "access controls" to include mechanisms that are primarily procedural or contractual, rather than technological in function. In this case, the Microsoft launcher may be part of Microsoft's user management infrastructure, but the video game files themselves are neither encrypted nor technically restricted beyond that procedural check. Once lawfully downloaded using authorized channels, the user possesses the full contents of the game and can likely use them as he wishes.

Moreover, with respect to the EULA: the enforceability of such agreements relies heavily on when and how the user assents to the terms. If the alternative launcher accesses files already lawfully obtained, and the user has not affirmatively accepted terms that could prohibit this method of execution, then any claim of breach becomes tenuous. Even assuming, arguendo, that the EULA was assented to, a violation of contract does not equate to copyright infringement, as affirmed by the Ninth Circuit in MDY v. Blizzard (9th Cir. 2010). There, the court drew a clear line between contractual terms and the rights under copyright, holding that breaching a EULA only implicates copyright law when it exceeds the scope of the license AND infringes on an exclusive right.

This suggests that there is a small legal gray area for the user of the alternative launcher, but I believe this is the only legal limitation that can be discussed in relation to the issue at hand. To answer the core question of if the operator of any software distributor needs to fear consequence for distributing this launcher: I would venture to say your exposure is close to zero.
</blockquote>
