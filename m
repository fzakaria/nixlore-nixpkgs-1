From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-signal: 0.4.3 -> unstable-2023-12-30
Date: Thu, 28 Dec 2023 17:10:29 +0000
Message-ID: <277367.rc1437789708@nixpkgs.nixlore.dev>
In-Reply-To: <277367.patch.9d764b9e6bd4@nixpkgs.nixlore.dev>
References: <277367@nixpkgs.nixlore.dev> <277367.patch.9d764b9e6bd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277367#discussion_r1437789708
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsignal-ffi/package.nix b/pkgs/by-name/li/libsignal-ffi/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +let
> +  # boring-sys expects the static libraries in build/ instead of lib/
> +  boringssl-wrapper = runCommand "boringssl-wrapper" { } ''
> +    mkdir $out
> +    cd $out
> +    cp -r ${boringssl.out}/lib build
> +    cp -r ${boringssl.dev}/include include
> +  '';

Could we also do this with `ln -s` instead of `cp -r`? This might save some disk space.
