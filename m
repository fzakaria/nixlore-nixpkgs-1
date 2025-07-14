From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm-oracle_24: init at 24.0.2
Date: Mon, 14 Jul 2025 15:29:18 +0000
Message-ID: <423224.rc2205221743@nixpkgs.nixlore.dev>
In-Reply-To: <423224.rc2203579985@nixpkgs.nixlore.dev>
References: <423224@nixpkgs.nixlore.dev> <423224.rc2203579985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423224#discussion_r2205221743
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

@farnoy I would recommend creating a PR to remove the JDK 23 version immediately after this one is merged.
