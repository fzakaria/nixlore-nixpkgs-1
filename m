From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Mon, 09 Sep 2024 14:48:17 +0000
Message-ID: <338264.rc1750411928@nixpkgs.nixlore.dev>
In-Reply-To: <338264.rc1749653611@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev> <338264.rc1749653611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#discussion_r1750411928
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
> @@ -117,7 +100,137 @@ let
> [...]
> +      wrapProgram $out/bin/bazel \
> +        --prefix PATH : ${lib.makeBinPath nativeBuildInputs}
> +    '';
> +
> +    meta.sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +  };
> +
> +  # The bootstrapped Bazel did not work on its own for vendoring, but a wrapped FHS did

Unfortunately, debugging this issue was a bit opaque. Bazel has a plethora of configuration settings, and it's hard to determine which are necessary in situations like this. I knew about the FHS trick from the (now sadly private) sourcegraph repo, so I tried it out and found it worked. We may be able to simplify this a bit, or I can remove the comment since it is more editorial than descriptive.
