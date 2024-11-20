From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] json2cdn: init at 0.1.0 and add to pkgs.formats
Date: Wed, 20 Nov 2024 13:13:37 +0000
Message-ID: <357556.rc1850295252@nixpkgs.nixlore.dev>
In-Reply-To: <357556.patch.141f581d6f64@nixpkgs.nixlore.dev>
References: <357556@nixpkgs.nixlore.dev> <357556.patch.141f581d6f64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357556#discussion_r1850295252
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/json2cdn/package.nix b/pkgs/by-name/js/json2cdn/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  __darwinAllowLocalNetworking = true;
> +
> +  gradleBuildTask = "shadowJar";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 build/libs/json2cdn-${finalAttrs.version}-all.jar $out/lib/json2cdn.jar

JARs don't have to be -m755
