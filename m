From: "Kilgarragh" <Kilgarragh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dm-media-converter: init at 2.5.5
Date: Mon, 03 Feb 2025 16:05:46 +0000
Message-ID: <373921.rc1939647525@nixpkgs.nixlore.dev>
In-Reply-To: <373921.rc1938312007@nixpkgs.nixlore.dev>
References: <373921@nixpkgs.nixlore.dev> <373921.rc1938312007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373921#discussion_r1939647525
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

now i get this "missing required binaries" message from dmMediaConverter. After trying to add a job, it says it cant find "ffprobe"

this appears to be related to the bin directory included in the portable being relative the the executable of dmMediaConverter.

I now propose this for the install phase and am ready to commit:
```nix
    runHook preInstall

    mkdir -p "$out"/bin/bin/x86_64-linux

    mv dmMediaConverter "$out"/bin

    ln -s "${lib.getExe ffmpeg}" "$out"/bin/bin/x86_64-linux/ffmpeg
    ln -s "${lib.getExe ffmpeg}" "$out"/bin/bin/x86_64-linux/ffmpeg.mfx
    ln -s "${lib.getExe' ffmpeg "ffprobe"}" "$out"/bin/bin/x86_64-linux/ffprobe

    runHook postInstall
```

after making these changes, I have gotten the package to build, run, and re-encode a test file
