From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yofi: init at 0.2.2
Date: Thu, 02 May 2024 22:51:55 +0000
Message-ID: <308481.rc1588507087@nixpkgs.nixlore.dev>
In-Reply-To: <308481.rc1588463698@nixpkgs.nixlore.dev>
References: <308481@nixpkgs.nixlore.dev> <308481.rc1588463698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308481#discussion_r1588507087
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yofi/package.nix b/pkgs/by-name/yo/yofi/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  cargoHash = "sha256-iSy/y1iwhR8x3wDIfazMeROSrJ8uRyA10hoNo6y2OQc=";
> +  buildInputs = buildDeps;
> +  nativeBuildInputs = buildDeps;
> +
> +  postFixup = ''
> +    patchelf $out/bin/yofi --add-rpath ${lib.makeLibraryPath buildDeps}
> +  '';

`patchelf` modifies the binary directly; it doesn't wrap it. More info here: https://github.com/NixOS/patchelf
