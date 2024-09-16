From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: do not build unit tests without doCheck
Date: Mon, 16 Sep 2024 14:13:55 +0000
Message-ID: <342315.rc1761247852@nixpkgs.nixlore.dev>
In-Reply-To: <342315.patch.a48fd588dead@nixpkgs.nixlore.dev>
References: <342315@nixpkgs.nixlore.dev> <342315.patch.a48fd588dead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342315#discussion_r1761247852
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
> @@ -83,6 +83,8 @@ in stdenv'.mkDerivation (finalAttrs: {
>      # Don't bundle qt qml files, relevant really only for darwin, but we set
>      # this for all platforms anyway.
>      "-DMUE_COMPILE_INSTALL_QTQML_FILES=OFF"
> +    # Don't build unit tests unless we are going to run them.
> +    (lib.cmakeBool "MUSE_ENABLE_UNIT_TESTS" finalAttrs.doCheck)

```suggestion
    (lib.cmakeBool "MUSE_ENABLE_UNIT_TESTS" finalAttrs.finalPackage.doCheck)
```

(Yes there are anti-patterns in other places)

(And yes the documentation isn't clear about this)

https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
