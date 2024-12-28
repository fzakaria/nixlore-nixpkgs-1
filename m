From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghostty: add nixos tests, add build options, fix x11 backend
Date: Sat, 28 Dec 2024 18:08:36 +0000
Message-ID: <368726.rc1898960330@nixpkgs.nixlore.dev>
In-Reply-To: <368726.rc1898940895@nixpkgs.nixlore.dev>
References: <368726@nixpkgs.nixlore.dev> <368726.rc1898940895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368726#discussion_r1898960330
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -1,40 +1,45 @@
> [...]
>    removeReferencesTo,
> -  stdenv,
>    versionCheckHook,
>    wrapGAppsHook4,
>    zig_0_13,
> -  zlib,
> +  # https://github.com/ghostty-org/ghostty/blob/4b4d4062dfed7b37424c7210d1230242c709e990/build.zig#L106
> +  withAdwaita ? true,

> I also don't think that there's any value in letting the user build the package without Adwaita.

I think upstream may disagree with you there, at least for now. Why else would this be an option?

> It should also be noted that there are a number of developers that work on the GTK frontend that want to eliminate the possibility of building without Adwaita.

If they do it'll be easy to remove. I don't see much reason in hiding this option in the meantime
