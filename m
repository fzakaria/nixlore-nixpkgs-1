From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] bazel_7: init at 7.0.0
Date: Wed, 01 Nov 2023 02:55:28 +0000
Message-ID: <262152.rc1378343786@nixpkgs.nixlore.dev>
In-Reply-To: <262152.patch.e8e45bc82ee3@nixpkgs.nixlore.dev>
References: <262152@nixpkgs.nixlore.dev> <262152.patch.e8e45bc82ee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262152#discussion_r1378343786
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
> @@ -0,0 +1,603 @@
> [...]
> +    mkdir -p $out/bin
> +
> +    # official wrapper scripts that searches for $WORKSPACE_ROOT/tools/bazel if
> +    # it can’t find something in tools, it calls
> +    # $out/bin/bazel-{version}-{os_arch} The binary _must_ exist with this
> +    # naming if your project contains a .bazelversion file.
> +    cp ./bazel_src/scripts/packages/bazel.sh $out/bin/bazel
> +    wrapProgram $out/bin/bazel $wrapperfile --suffix PATH : ${defaultShellPath}

Shouldn't this wrapping be applied to the versioned binary instead of the launcher wrapper script? After all we need this default shell path appended regardless of how bazel is launched.
