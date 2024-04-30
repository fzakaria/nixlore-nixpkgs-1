From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: 0.97 -> 0.98.2
Date: Tue, 30 Apr 2024 03:49:23 +0000
Message-ID: <307538.rc1584093813@nixpkgs.nixlore.dev>
In-Reply-To: <307538.rc1582544669@nixpkgs.nixlore.dev>
References: <307538@nixpkgs.nixlore.dev> <307538.rc1582544669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307538#discussion_r1584093813
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/got/package.nix b/pkgs/by-name/go/got/package.nix
> @@ -45,13 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  installCheckPhase = ''
> -    runHook preInstallCheck
> -    test "$($out/bin/got --version)" = "got ${finalAttrs.version}"
> -    runHook postInstallCheck
> -  '';
> +  passthru.tests.version = testers.testVersion {
> +    package = finalAttrs.finalPackage;
> +  };

`passthru` is similar to `meta` in the sense that a modification in `passthru` does not trigger a mass rebuild.

Usually we use `passthru` in order to collect some useful info from the derivation and expose it to the external world.

E.G. suppose you have a parameter, `uiType`, that enables a fancy UI in `got`, and the end user wants to know which GUI type was used (say, `cli, curses, gtk3, qt10`).

Then you can write

```nix
passthru = {
   uiType =
     if enableCurses then "curses"
     else if enableGtk3 then "gtk3"
     else "cli";
};
```

This way, the end user can evaluate `got.uiType` to know what UI was enabled.

------------------------------

Obviously the code above is a crude example. Usually we do cleaner and more useful stuff.

E.G. in `live555` we put a test: 

```nix
passthru.tests = {
   inherit vlc;
};
```

This way we can test this by calling `live555.tests.vlc`.

The idea is that `vlc` depends on `live555`, and sometimes the `vlc` team does not update its code when `live555` introduces a breaking change. So we at Nixpkgs catch this by running this test.
