From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] onnxruntime: Add support for openvino execution provider
Date: Fri, 28 Feb 2025 15:30:42 +0000
Message-ID: <380543.rc1975607456@nixpkgs.nixlore.dev>
In-Reply-To: <380543.patch.aee7b54142dc@nixpkgs.nixlore.dev>
References: <380543@nixpkgs.nixlore.dev> <380543.patch.aee7b54142dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380543#discussion_r1975607456
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -236,13 +246,17 @@ effectiveStdenv.mkDerivation rec {
>        ../include/onnxruntime/core/framework/provider_options.h \
>        ../include/onnxruntime/core/providers/cpu/cpu_provider_factory.h \
>        ../include/onnxruntime/core/session/onnxruntime_*.h
> +  '' + lib.optionalString openvinoSupport ''
> +    # hack to allow onnxruntime to find openvino libraries
> +    ln -s ${lib.getLib openvino}/runtime/lib/*/libopenvino{,_c,_auto*,_intel*,_hetero*,_onnx*}.so.* $out/lib/

We could maybe use patchelf here instead
