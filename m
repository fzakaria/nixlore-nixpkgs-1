From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] icu: use upstream icu (again) on Darwin
Date: Wed, 19 Feb 2025 19:42:58 +0000
Message-ID: <383155.rc1962271719@nixpkgs.nixlore.dev>
In-Reply-To: <383155.patch.027345fc85cc@nixpkgs.nixlore.dev>
References: <383155@nixpkgs.nixlore.dev> <383155.patch.027345fc85cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383155#discussion_r1962271719
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bun/package.nix b/pkgs/by-name/bu/bun/package.nix
> @@ -44,7 +57,7 @@ stdenvNoCC.mkDerivation rec {
>    postPatchelf =
>      lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
>        wrapProgram $out/bin/bun \
> -        --prefix DYLD_LIBRARY_PATH : ${lib.makeLibraryPath [ darwin.ICU ]}
> +        --prefix DYLD_LIBRARY_PATH : ${lib.makeLibraryPath [ icucore ]}
>      ''

I’m okay with doing this, but did `install_name_tool` not end up working?

I’d probably prefer leaving the binary alone over `DYLD_LIBRARY_PATH` shenanigans, since this still makes it possible for users of Bun to invoke external tools that are linked against Apple’s ICU and for havoc to result (because they target a newer OS version than our `darwin.ICU`, say). I don’t think supporting macOS 12 when upstream doesn’t is worth risking that kind of tricky‐to‐debug situation. But if `install_name_tool` works then I’m happy to go with that, as it’s probably not common to use Nixpkgs packages in a Hardened Runtime app anyway, so I think the entitlements shouldn’t matter.
