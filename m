From: "Kilgarragh" <Kilgarragh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dm-media-converter: init at 2.5.5
Date: Sat, 01 Feb 2025 18:43:45 +0000
Message-ID: <373921.rc1938324639@nixpkgs.nixlore.dev>
In-Reply-To: <373921.rc1938312007@nixpkgs.nixlore.dev>
References: <373921@nixpkgs.nixlore.dev> <373921.rc1938312007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373921#discussion_r1938324639
X-GitHub-Login: Kilgarragh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dm-media-converter/package.nix b/pkgs/by-name/dm/dm-media-converter/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  unpackCmd = "tar -xzf $src --strip-components=1";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +
> +    mv dmMediaConverter bin --target-directory $out/bin

i can't get this one to build. Even after adding `ffprobe` to the dependencies
