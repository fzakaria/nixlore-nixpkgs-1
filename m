From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Sat, 26 Oct 2024 19:30:23 +0000
Message-ID: <338264.rc1817916944@nixpkgs.nixlore.dev>
In-Reply-To: <338264.rc1817910523@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev> <338264.rc1817910523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#discussion_r1817916944
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
> @@ -117,8 +101,161 @@ let
> [...]
> +        ${bazelForDeps}/bin/bazel --server_javabase=${runJdk} vendor src:bazel_nojdk \
> +        --curses=no \
> +        --vendor_dir ../vendor_dir \
> +        --verbose_failures \
> +        --experimental_strict_java_deps=off \
> +        --strict_proto_deps=off \
> +        --tool_java_runtime_version=local_jdk_21 \
> +        --java_runtime_version=local_jdk_21 \

though there's more use of local_jdk and patching related to that, so maybe local_jdk fits better
