From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dm-media-converter: init at 2.5.5
Date: Sat, 01 Feb 2025 19:11:25 +0000
Message-ID: <373921.rc1938328893@nixpkgs.nixlore.dev>
In-Reply-To: <373921.rc1938312007@nixpkgs.nixlore.dev>
References: <373921@nixpkgs.nixlore.dev> <373921.rc1938312007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373921#discussion_r1938328893
X-GitHub-Login: FliegendeWurst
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

You would need to add ffprobe at the top too
