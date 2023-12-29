From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-signal: 0.4.3 -> unstable-2023-12-30
Date: Fri, 29 Dec 2023 11:25:38 +0000
Message-ID: <277367.rc1438160768@nixpkgs.nixlore.dev>
In-Reply-To: <277367.rc1437789708@nixpkgs.nixlore.dev>
References: <277367@nixpkgs.nixlore.dev> <277367.rc1437789708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277367#discussion_r1438160768
X-GitHub-Login: niklaskorz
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

Done, looks like boring-sys is fine with symlinks :)
