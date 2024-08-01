From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nexusmods-app: refactor the unfree variant
Date: Thu, 01 Aug 2024 20:39:32 +0000
Message-ID: <331355.rc1700815165@nixpkgs.nixlore.dev>
In-Reply-To: <331355.rc1700780524@nixpkgs.nixlore.dev>
References: <331355@nixpkgs.nixlore.dev> <331355.rc1700780524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331355#discussion_r1700815165
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -1,26 +1,21 @@
> [...]
> +  fetchFromGitHub,
> +  fontconfig,
> +  libICE,
> +  libSM,
> +  libX11,
> +  nexusmods-app,
> +  runCommand,
> +  pname ? "nexusmods-app",

Regarding `pname` as a package argument: that was discussed in a few comments above, mostly from here onwards: https://github.com/NixOS/nixpkgs/pull/331355#issuecomment-2262888714

Regarding the motivation for dropping `enableUnfree`, see this comment: https://github.com/NixOS/nixpkgs/pull/331355#issuecomment-2262848081

> Having to override _7zz is much more technically difficult than setting enableUnfree = true.

I don't agree that `_7zz = pkgs._7zz-rar` is **significantly** more difficult than `enableUnfree = true`.

I also prefer how the former is intrinsically clear about its purpose.

At first glance, the later could be interpreted as any number of unfree things being enabled.

> And finally, enableUnfree means we can easily add more optional unfree components if necessary without changing the function signature.

Maybe I'll eat my words, but I don't see that as a likely scenario. Nexusmods-app is committed to being an open source project with open source dependencies.

It is just unfortunate that one  optional feature of one dependency currently requires an unfree license.

If there were multiple unfree features to be enabled, then an `enableUnfree` argument would be more useful, I agree. If that happens we can revisit this 😀
