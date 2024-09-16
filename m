From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: do not build unit tests without doCheck
Date: Mon, 16 Sep 2024 13:59:12 +0000
Message-ID: <342315.rc1761219894@nixpkgs.nixlore.dev>
In-Reply-To: <342315.patch.a48fd588dead@nixpkgs.nixlore.dev>
References: <342315@nixpkgs.nixlore.dev> <342315.patch.a48fd588dead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342315#discussion_r1761219894
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
> @@ -83,6 +83,8 @@ in stdenv'.mkDerivation (finalAttrs: {
>      # Don't bundle qt qml files, relevant really only for darwin, but we set
>      # this for all platforms anyway.
>      "-DMUE_COMPILE_INSTALL_QTQML_FILES=OFF"
> +    # Don't build unit tests unless we are going to run them.
> +    "-DMUSE_ENABLE_UNIT_TESTS=${if finalAttrs.doCheck then "ON" else "OFF"}"

Hmm that's a dilemma I faced a few times in the past. Usually the rule of thumb I go with here is: "Testing that unit tests build, is useful even when running them is disabled, because that's a test within itself". That argument is relevant mostly when the package might be cross compiled.

However in this case, I'm not sure - we never run these tests, even on native builds, so IDK... In anycase:

```suggestion
    # Don't build unit tests unless we are going to run them.
    (lib.cmakeBool "MUSE_ENABLE_UNIT_TESTS" finalAttrs.doCheck)
```
