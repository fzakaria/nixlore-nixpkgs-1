From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.cudnn_9_3: init at 9.3.0.75
Date: Thu, 08 Aug 2024 06:19:05 +0000
Message-ID: <331942.rc1708718788@nixpkgs.nixlore.dev>
In-Reply-To: <331942.rc1703420818@nixpkgs.nixlore.dev>
References: <331942@nixpkgs.nixlore.dev> <331942.rc1703420818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331942#discussion_r1708718788
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cudnn/fixup.nix b/pkgs/development/cuda-modules/cudnn/fixup.nix
> @@ -40,10 +40,16 @@ finalAttrs: prevAttrs: {
> [...]
> -    ${meta.getExe' patchelf "patchelf"} $lib/lib/libcudnn.so --add-needed libcudnn_cnn_infer.so
> -    ${meta.getExe' patchelf "patchelf"} $lib/lib/libcudnn_ops_infer.so --add-needed libcublas.so --add-needed libcublasLt.so
> -  '';
> +  postFixup =
> +    strings.optionalString
> +      (
> +        strings.versionAtLeast finalAttrs.version "8.0.5.0"
> +        && strings.versionOlder finalAttrs.version "9.0.0.0"

Done!
