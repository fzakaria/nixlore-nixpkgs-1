From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.1.1
Date: Wed, 19 Mar 2025 12:40:47 +0000
Message-ID: <362414.rc2003237974@nixpkgs.nixlore.dev>
In-Reply-To: <362414.patch.fae10f50108a@nixpkgs.nixlore.dev>
References: <362414@nixpkgs.nixlore.dev> <362414.patch.fae10f50108a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362414#discussion_r2003237974
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
> @@ -0,0 +1,836 @@
> [...]
> +
> +    postFixup = ''
> +      wrapProgram $out/bin/bazel \
> +        --prefix PATH : ${lib.makeBinPath nativeBuildInputs}
> +    '';
> +
> +    meta.sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +  };

Prefer to extract this to its own package:

```
bazelBootstrap = callPackage ./bootstrap.nix { inherit whatever };
```
