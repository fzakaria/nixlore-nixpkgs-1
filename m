From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm-oracle_24: init at 24.0.2
Date: Mon, 14 Jul 2025 09:36:33 +0000
Message-ID: <423224.rc2204368353@nixpkgs.nixlore.dev>
In-Reply-To: <423224.rc2203579985@nixpkgs.nixlore.dev>
References: <423224@nixpkgs.nixlore.dev> <423224.rc2203579985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423224#discussion_r2204368353
X-GitHub-Login: farnoy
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

@emaryn I think your version of this PR was probably best, it's too bad you closed it. I was mostly just trying to get it to work first and what you reviewed was not a cleaned u pversion, but I agree that patchelf step should only be done on 24 onwards.

I think the issue requesting an update to the package and our PRs all landed in quick succession, I was not aware of either that issue or your PR when I worked on this.

As for keeping older versions around, I'm not sure what the best policy is, maintaining these versions is probably not a big deal (until the build system changes but I think that's unlikely), but a warning about EOL would be nice to have.
