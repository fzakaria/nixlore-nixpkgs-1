From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] bazel_7: init at 7.0.0
Date: Wed, 01 Nov 2023 02:59:22 +0000
Message-ID: <262152.rc1378345516@nixpkgs.nixlore.dev>
In-Reply-To: <262152.patch.e8e45bc82ee3@nixpkgs.nixlore.dev>
References: <262152@nixpkgs.nixlore.dev> <262152.patch.e8e45bc82ee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262152#discussion_r1378345516
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
> @@ -0,0 +1,603 @@
> [...]
> +    text = ''
> +      startup --server_javabase=${buildJdk}
> +
> +      # Register nix-specific nonprebuilt java toolchains
> +      build --extra_toolchains=@bazel_tools//tools/jdk:all
> +      # and set bazel to use them by default
> +      build --tool_java_runtime_version=local_jdk
> +      build --java_runtime_version=local_jdk

I think all this should be conditional on `enableNixHacks` too, even though it wasn't in the previous versions, since it is in line with the other features we put in to make it work inside a sandbox.
