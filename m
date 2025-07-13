From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm-oracle_24: init at 24.0.2
Date: Sun, 13 Jul 2025 22:50:50 +0000
Message-ID: <423224.rc2203579985@nixpkgs.nixlore.dev>
In-Reply-To: <423224.patch.70116444439e@nixpkgs.nixlore.dev>
References: <423224@nixpkgs.nixlore.dev> <423224.patch.70116444439e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423224#discussion_r2203579985
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix b/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix
> @@ -3,14 +3,21 @@
> [...]
>    meta.license = lib.licenses.unfree;
>    pname = "graalvm-oracle";
> -}
> +}).overrideAttrs (prev: {
> +  propagatedBuildInputs = (prev.propagatedBuildInputs or []) ++ [ onnxruntime ];
> +  postFixup = (prev.postFixup or "") + ''
> +    patchelf --replace-needed libonnxruntime.so.1.18.0 libonnxruntime.so.1 $out/lib/svm/profile_inference/onnx/native/libonnxruntime4j_jni.so
> +  '';

How does this differ from the `autoPatchelfIgnoreMissingDeps` approach used in PR #423088 ?
