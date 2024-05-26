From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: Enable updateAutotoolsGnuConfigScriptsHook
Date: Sun, 26 May 2024 15:45:53 +0000
Message-ID: <313496.rc1615252397@nixpkgs.nixlore.dev>
In-Reply-To: <313496.patch.846de80d1cc8@nixpkgs.nixlore.dev>
References: <313496@nixpkgs.nixlore.dev> <313496.patch.846de80d1cc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313496#discussion_r1615252397
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/pkg-config/default.nix b/pkgs/development/tools/misc/pkg-config/default.nix
> @@ -21,6 +21,8 @@ stdenv.mkDerivation rec {
>    # These three tests fail due to a (desired) behavior change from our ./requires-private.patch
>    postPatch = if vanilla then null else ''
>      rm -f check/check-requires-private check/check-gtk check/missing
> +    # this could be accomplished by updateAutotoolsGnuConfigScriptsHook, but that causes infinite recursion
> +    substituteInPlace ./config.guess ./glib/config.guess --replace-fail /usr/bin/uname uname
>    '';

```suggestion
  postPatch = 
    # this could be accomplished by updateAutotoolsGnuConfigScriptsHook, but that causes infinite recursion
    ''
      substituteInPlace ./config.guess ./glib/config.guess --replace-fail /usr/bin/uname uname
    '' + lib.optionalString (!vanilla) ''
      rm -f check/check-requires-private check/check-gtk check/missing
    '';
```
Also, what is the point of `vanilla`, I wonder...
