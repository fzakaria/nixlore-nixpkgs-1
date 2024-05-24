From: "malt3" <malt3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel_7: 7.1.0 -> 7.1.2
Date: Fri, 24 May 2024 13:01:57 +0000
Message-ID: <314279.rc1613450744@nixpkgs.nixlore.dev>
In-Reply-To: <314279.patch.06ec8f8544da@nixpkgs.nixlore.dev>
References: <314279@nixpkgs.nixlore.dev> <314279.patch.06ec8f8544da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314279#discussion_r1613450744
X-GitHub-Login: malt3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/cpp-test.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/cpp-test.nix
> @@ -24,8 +24,8 @@ let
>      # Take all the rules_ deps, bazel_ deps and their transitive dependencies,
>      # but none of the platform-specific binaries, as they are large and useless.
>      requiredDepNamePredicate = name:
> -      null == builtins.match ".*(macos|osx|linux|win|apple|android|maven).*" name
> -      && null != builtins.match "(platforms|com_google_|protobuf|rules_|bazel_).*" name ;
> +      null == builtins.match ".*(macos|osx|linux|win|android|maven).*" name
> +      && null != builtins.match "(platforms|com_google_|protobuf|rules_|bazel_|apple_support).*" name;

This might no longer filter all platform specific deps with `apple` in the name. I needed this to allow downloading of `apple_support`. Suggestions welcome.
