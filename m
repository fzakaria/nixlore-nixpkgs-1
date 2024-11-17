From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] upscaler: init at 1.4.0
Date: Sun, 17 Nov 2024 03:24:16 +0000
Message-ID: <356497.rc1845280961@nixpkgs.nixlore.dev>
In-Reply-To: <356497.patch.6da00ff00301@nixpkgs.nixlore.dev>
References: <356497@nixpkgs.nixlore.dev> <356497.patch.6da00ff00301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356497#discussion_r1845280961
X-GitHub-Login: getchoo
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

I'm not a big fan of this as we've just finished compiling upscayl-bin. Could you try something like

```nix
{
  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isLinux "--push-state --as-needed -lvulkan --pop-state";
}
```
or
```nix
{
  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isLinux "-rpath ${lib.makeLibrarypath [ vulkan-loader ]}";
}
```

Both of these will do basically the same thing, but just when compiling instead of after
