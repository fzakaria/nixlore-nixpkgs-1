From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] upscaler: init at 1.4.0
Date: Sun, 17 Nov 2024 10:20:45 +0000
Message-ID: <356497.rc1845399926@nixpkgs.nixlore.dev>
In-Reply-To: <356497.rc1845280961@nixpkgs.nixlore.dev>
References: <356497@nixpkgs.nixlore.dev> <356497.rc1845280961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356497#discussion_r1845399926
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upscayl-ncnn/package.nix b/pkgs/by-name/up/upscayl-ncnn/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    cp -r ${finalAttrs.models}/models $out/share
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    patchelf $out/bin/upscayl-bin --add-needed libvulkan.so
> +  '';

Fair point, might be worth applying similar refactors to `realesrgan-ncnn-vulkan` to keep them in sync then. Will probably open a PR on that after this passes review.
