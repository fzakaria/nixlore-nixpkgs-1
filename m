From: "kasimeka" <kasimeka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] krohnkite: init at 0.9.7
Date: Thu, 10 Oct 2024 04:29:53 +0000
Message-ID: <340606.rc1794618240@nixpkgs.nixlore.dev>
In-Reply-To: <340606.patch.5757e527383d@nixpkgs.nixlore.dev>
References: <340606@nixpkgs.nixlore.dev> <340606.patch.5757e527383d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340606#discussion_r1794618240
X-GitHub-Login: kasimeka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/third-party/krohnkite/default.nix b/pkgs/kde/third-party/krohnkite/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  npmBuildScript = "tsc";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    substituteInPlace Makefile --replace-fail '7z a -tzip' 'zip -r'
> +    make krohnkite-${version}.kwinscript
> +    kpackagetool6 --type=KWin/Script --install=krohnkite-${version}.kwinscript --packageroot=$out/share/kwin/scripts

relying on the attr `version` inside `installPhase` is making it cumbersome to override `src`, doing a typical version override like the following fails with `make: *** No rule to make target 'kronhkite-0.9.7.kwinscript'.`

```nix
(kdePackages.krohnkite.overrideAttrs (_oldAttrs: let
  rev = "0.9.8.2";
in {
  version = rev;
  src = fetchFromGitHub {
    inherit rev;
    owner = "anametologin";
    repo = "krohnkite";
    hash = "sha256-chADfJ1zaufnwi4jHbEN1Oec3XFNw0YsZxLFhnY3T9w=";
  };
}))
```

So I tried to override the `installPhase` to remove the dependency on `version` as follows and was able to successfully build 0.9.8.2, @Ben9986 wdyt of this change? I can create a PR to add it if you don't mind.
```suggestion
    make KWINPKG_FILE=krohnkite.kwinscript krohnkite.kwinscript
    kpackagetool6 --type=KWin/Script --install=krohnkite.kwinscript --packageroot=$out/share/kwin/scripts
```


also sorry for commenting on a merged PR, but I couldn't find an issue type that suites "minor UX improvement suggestion"
