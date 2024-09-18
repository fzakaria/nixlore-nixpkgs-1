From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 010editor: init at 15.0.1
Date: Wed, 18 Sep 2024 08:25:16 +0000
Message-ID: <331313.rc1764618417@nixpkgs.nixlore.dev>
In-Reply-To: <331313.patch.f4be7b83f154@nixpkgs.nixlore.dev>
References: <331313@nixpkgs.nixlore.dev> <331313.patch.f4be7b83f154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331313#discussion_r1764618417
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_0/_010editor/package.nix b/pkgs/by-name/_0/_010editor/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +      # Patch executable runtime
> +      patchelf \
> +        --set-rpath ${stdenv.cc.cc.lib}/lib:${stdenv.cc.cc.lib}/lib64 \
> +        $out/opt/${finalAttrs.pname}
> +
> +      # Unset wrapped QT plugins since they're already included in the package,
> +      # else the program crashes because of the conflict
> +      makeWrapper $out/opt/${finalAttrs.pname} $out/bin/${finalAttrs.pname} \

Don't use `finalAttrs.pname` here, as the `installPhase` would break on an overriden version of the package with a different `pname`.
