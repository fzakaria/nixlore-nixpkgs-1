From: "Kilgarragh" <Kilgarragh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dm-media-converter: init at 2.5.5
Date: Sun, 02 Feb 2025 17:00:03 +0000
Message-ID: <373921.rc1938534862@nixpkgs.nixlore.dev>
In-Reply-To: <373921.rc1938312007@nixpkgs.nixlore.dev>
References: <373921@nixpkgs.nixlore.dev> <373921.rc1938312007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373921#discussion_r1938534862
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

At first I get `undefined variable 'ffprobe'` for line 50. After adding it to the file dependencies at the top, all I get is this cryptic error `lib.customisation.callPackageWith: Function called without required argument "ffprobe"` for the line I added the `ffprobe` dependency to. along side a presumably unhelpful "did you mean `lprobe`" message
