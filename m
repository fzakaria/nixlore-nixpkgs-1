From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.1.1
Date: Wed, 19 Mar 2025 13:10:21 +0000
Message-ID: <362414.rc2003294374@nixpkgs.nixlore.dev>
In-Reply-To: <362414.patch.fae10f50108a@nixpkgs.nixlore.dev>
References: <362414@nixpkgs.nixlore.dev> <362414.patch.fae10f50108a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362414#discussion_r2003294374
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
> @@ -0,0 +1,836 @@
> [...]
> +    mkdir -p $out/bin
> +
> +    # official wrapper scripts that searches for $WORKSPACE_ROOT/tools/bazel if
> +    # it can’t find something in tools, it calls
> +    # $out/bin/bazel-{version}-{os_arch} The binary _must_ exist with this
> +    # naming if your project contains a .bazelversion file.
> +    cp ./bazel_src/scripts/packages/bazel.sh $out/bin/bazel
> +    versionned_bazel="$out/bin/bazel-${version}-${system}-${arch}"

```suggestion
    versioned_bazel="$out/bin/bazel-${version}-${system}-${arch}"
```

minor typo
