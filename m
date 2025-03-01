From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] onnxruntime: Add support for openvino execution provider
Date: Sat, 01 Mar 2025 06:31:41 +0000
Message-ID: <380543.rc1976330367@nixpkgs.nixlore.dev>
In-Reply-To: <380543.rc1975607456@nixpkgs.nixlore.dev>
References: <380543@nixpkgs.nixlore.dev> <380543.rc1975607456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380543#discussion_r1976330367
X-GitHub-Login: mweinelt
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

Fixing the cmake install dirs of openvino resolved this.
