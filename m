From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 22:46:08 +0000
Message-ID: <346043.rc1786916390@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.75bc428cf242@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.75bc428cf242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786916390
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcbuild/package.nix b/pkgs/by-name/xc/xcbuild/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +
> +    mkdir -p "$xcrun/bin"
> +    ln -s "$out/bin/xcrun" "$xcrun/bin/xcrun"
> +
> +    # xcbuild and xcrun support absolute paths, but they can’t find the SDK with the way it’s set up in
> +    # the store. Fortunately, the combination of `DEVELOPER_DIR` and a plain `SDKROOT` is enough.
> +    wrapProgram "$out/bin/xcbuild" --set SDKROOT macosx
> +    wrapProgram "$out/bin/xcrun" --set SDKROOT macosx

In theory, there should be some special handling for the various versions of `DEVELOPER_DIR`, but I want to see an example of where that’s needed. This also seems to work, and I want to get this merged.

Any additional wrapping is further complicated by the fact that xcbuild has to use a binary wrapper to avoid propagating a prior stage Bash to the final stdenv.
