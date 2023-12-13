From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce: use NATIVE_IMAGE_DEPRECATED_BUILDER_SANITATION instead of CC wrapper
Date: Wed, 13 Dec 2023 16:05:29 +0000
Message-ID: <273961.rc1425572404@nixpkgs.nixlore.dev>
In-Reply-To: <273961.patch.ed5b0bccf54e@nixpkgs.nixlore.dev>
References: <273961@nixpkgs.nixlore.dev> <273961.patch.ed5b0bccf54e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273961#discussion_r1425572404
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-graalvm-native-image/default.nix b/pkgs/build-support/build-graalvm-native-image/default.nix
> @@ -49,6 +49,11 @@ stdenv.mkDerivation ({
>  
>    nativeImageBuildArgs = nativeImageBuildArgs ++ extraNativeImageBuildArgs ++ [ graalvmXmx ];
>  
> +  # Workaround GraalVM issue where the builder does not have access to the
> +  # environment variables since 21.0.0
> +  # https://github.com/oracle/graal/pull/6095

```suggestion
  # https://github.com/oracle/graal/pull/6095
  # https://github.com/oracle/graal/issues/7502
```
I'd add a link to the issue you created, I think the information there is useful
