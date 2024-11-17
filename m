From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] upscaler: init at 1.4.0
Date: Sun, 17 Nov 2024 10:17:37 +0000
Message-ID: <356497.rc1845399324@nixpkgs.nixlore.dev>
In-Reply-To: <356497.rc1845280695@nixpkgs.nixlore.dev>
References: <356497@nixpkgs.nixlore.dev> <356497.rc1845280695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356497#discussion_r1845399324
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upscayl-ncnn/package.nix b/pkgs/by-name/up/upscayl-ncnn/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/share
> +
> +    cp upscayl-bin $out/bin/
> +    cp -r ${finalAttrs.models}/models $out/share

If linking the models, will they be present in store paths even if users install from caches?
