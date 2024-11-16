From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] upscaler: init at 1.4.0
Date: Sat, 16 Nov 2024 16:39:54 +0000
Message-ID: <356497.rc1845064579@nixpkgs.nixlore.dev>
In-Reply-To: <356497.patch.6da00ff00301@nixpkgs.nixlore.dev>
References: <356497@nixpkgs.nixlore.dev> <356497.patch.6da00ff00301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356497#discussion_r1845064579
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upscayl-ncnn/package.nix b/pkgs/by-name/up/upscayl-ncnn/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    patchelf $out/bin/upscayl-bin --add-needed libvulkan.so
> +  '';
> +
> +  meta = with lib; {
> +    # changelog = "";
> +    description = "The Upscayl backend powered by the NCNN framework and Real-ESRGAN architecture";

```suggestion
    description = "Upscayl backend powered by the NCNN framework and Real-ESRGAN architecture";
```
See https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
