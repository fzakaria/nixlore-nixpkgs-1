From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.cudnn_9_3: init at 9.3.0.75
Date: Sun, 04 Aug 2024 23:56:14 +0000
Message-ID: <331942.rc1703420939@nixpkgs.nixlore.dev>
In-Reply-To: <331942.patch.3772ad92a310@nixpkgs.nixlore.dev>
References: <331942@nixpkgs.nixlore.dev> <331942.patch.3772ad92a310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331942#discussion_r1703420939
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cudnn/fixup.nix b/pkgs/development/cuda-modules/cudnn/fixup.nix
> @@ -40,10 +40,16 @@ finalAttrs: prevAttrs: {
> [...]
> +  postFixup =
> +    strings.optionalString
> +      (
> +        strings.versionAtLeast finalAttrs.version "8.0.5.0"
> +        && strings.versionOlder finalAttrs.version "9.0.0.0"
> +      )
> +      ''
> +        ${meta.getExe' patchelf "patchelf"} $lib/lib/libcudnn.so --add-needed libcudnn_cnn_infer.so

Since nixfmt inflates the diff anyway, `getExe' patchelf "patchelf"` is just `getExe patchelf` (if changing, change in a separate commit)
