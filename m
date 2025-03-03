From: "bellackn" <bellackn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roomarranger: init at 10.0.1
Date: Mon, 03 Mar 2025 07:50:28 +0000
Message-ID: <384740.rc1977021213@nixpkgs.nixlore.dev>
In-Reply-To: <384740.rc1974056155@nixpkgs.nixlore.dev>
References: <384740@nixpkgs.nixlore.dev> <384740.rc1974056155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384740#discussion_r1977021213
X-GitHub-Login: bellackn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roomarranger/package.nix b/pkgs/by-name/ro/roomarranger/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/lib $out/bin
> +    cp -r rooarr-bin/* $out/lib/
> +
> +    # Remove bundled dynamic libraries
> +    rm -f $out/lib/*.so*

hey @9999years, i've tried around a bit and it works if i only remove the dynamic libs that refer to Qt major version 6. if i leave all the libs in, it also won't start.

it seems to be an issue that this version of roomarranger was built with Qt 6.8.1, whereas the version on nixpkgs is already 6.8.2. as far as i've learned now, Qt is especially picky with its versions. i guess you could use an overlay to address this, but i'm afraid that we'll go through dependency hell then.

so, i kind of don't want to fiddle around with this any more than necessary. if there's a Qt expert out there who knows the best way to cleanly fix this, i'm more than happy to apply it. but the way it is **now** works good enough for most people i'd say, also the desktop entry works now.

please let me know if there's anything else you'd want to see in the PR. and again, thanks for your time to do these reviews. :)
