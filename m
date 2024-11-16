From: "David-Kopczynski" <David-Kopczynski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nav: init at 1.2.1
Date: Sat, 16 Nov 2024 16:45:28 +0000
Message-ID: <356071.rc1845071141@nixpkgs.nixlore.dev>
In-Reply-To: <356071.rc1843371154@nixpkgs.nixlore.dev>
References: <356071@nixpkgs.nixlore.dev> <356071.rc1843371154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356071#discussion_r1845071141
X-GitHub-Login: David-Kopczynski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nav/package.nix b/pkgs/by-name/na/nav/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    url = "https://github.com/Jojo4GH/nav/releases/download/v${version}/nav-${platform}.tar.gz";
> +    sha256 =
> +      {
> +        x86_64-linux = "sha256-ihn5wlagmujHlSfJpgojQNqa4NjLF1wk2pt8wHi60DY=";
> +        aarch64-linux = "sha256-l3rKu3OU/TUUjmx3p06k9V5eN3ZDNcxbxObLqVQ2B7U=";
> +      }
> +      .${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
> +  };

While looking for `gradle2nix`, I could not find any documentation in this repository at first and thus tried to get it running with [gradle](https://nixos.org/manual/nixpkgs/unstable/#gradle). However, we could not get the build running (our latest config is shown below).

This is the reason, I looked into `gradle2nix` again. The repository is currently migrating to [V2](https://github.com/tadfisher/gradle2nix/tree/v2) with functionality that is not (yet?) available for nixpkgs. We are currently wondering how to achieve the build and would like to know whether to stick to the binaries or if we should use:
```nix
let
  gradle2nix = import (fetchTarball "https://github.com/tadfisher/gradle2nix/archive/v2.tar.gz")  {};
in
gradle2nix.buildGradlePackage { ... }
```
*(as described in the documentation for `gradle2nix`)*

Would love to know how to proceed or where to get further information.

Nix Config for gradle.fetchDeps
We tried many variations of this file with `gradleUpdateTask`, `gradleUpdateScript`, and `gradleFlags`, but all of them failed at the dependency download or building step. @Jojo4GH's theory was that the dependency resolution does not work for `common` architectures, failing at downloading `kotlin-stdlib:2.0.0` for `arm64`.
```nix
{
  stdenv,
  lib,
  fetchFromGitHub,
  gradle,
  makeWrapper,
  jre,
  nix-update-script,
}:

stdenv.mkDerivation (finalAttrs: rec {
  pname = "nav";
  version = "1.2.1";

  src = fetchFromGitHub {
    owner = "Jojo4GH";
    repo = "nav";
    rev = "v${version}";
    hash = "sha256-rS64lvS8lBpOsNq+abqqLrX5HJsPTdVx6Akjg9S/pyQ=";
  };

  nativeBuildInputs = [
    gradle
  ];

  mitmCache = gradle.fetchDeps {
    inherit (finalAttrs) pname;
    data = ./deps.json;
  };

  __darwinAllowLocalNetworking = true;

  installPhase = ''
    runHook preInstall

    # this was never reached...

    runHook postInstall
  '';

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "The Interactive and Stylish Replacement for ls & cd";
    longDescription = ''
      To make use of nav, add the following lines to your configuration:
      `programs.bash.shellInit = "eval \"$(nav --init bash)\"";` and
      `programs.zsh.shellInit = "eval \"$(nav --init zsh)\"";`
    '';
    homepage = "https://github.com/Jojo4GH/nav";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [
      David-Kopczynski
      Jojo4GH
    ];
    platforms = lib.platforms.linux;
    sourceProvenance = with lib.sourceTypes; [
      fromSource
      binaryBytecode # for gradle dependencies
    ];
    mainProgram = "nav";
  };
})
```
