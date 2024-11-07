From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error when using `swiftc` to build a derivation
Date: Thu, 07 Nov 2024 08:07:17 +0000
Message-ID: <354160.c2461571590@nixpkgs.nixlore.dev>
In-Reply-To: <354160@nixpkgs.nixlore.dev>
References: <354160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354160#issuecomment-2461571590
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, that did the trick. The following builds as expected:

```nix
{
  lib,
  fetchFromGitHub,
  swift,
  swiftPackages,
}:
swiftPackages.stdenv.mkDerivation {
  name = "pam-watchid";
  src = fetchFromGitHub {
    owner = "biscuitehh";
    repo = "pam-watchid";
    rev = "6061b86e96c766085718d4589c974184d86cf1d3";
    hash = "sha256-EJekXScC2Oay2ySb+xT1VusZ265WNh3JjezsbSBSEB4=";
  };
  nativeBuildInputs = [ swift ];
  buildPhase = ''
    runHook preBuild

    swiftc watchid-pam-extension.swift \
      -o pam_watchid.so \
      -emit-library \
      -Ounchecked

    runHook postBuild
  '';
  installPhase = ''
    runHook preInstall

    mkdir -p $out/lib/pam
    cp pam_watchid.so $out/lib/pam

    runHook postInstall
  '';
  meta = with lib; {
    homepage = "https://github.com/biscuitehh/pam-watchid";
    description = "PAM plugin module that allows the Apple Watch to be used for authentication";
    license = licenses.unlicense;
    maintainers = with maintainers; [ mirkolenz ];
    platforms = platforms.darwin;
  };
}
```

Note that I needed to remove the patch since the new policy is not available in the default apple sdk. I tried overriding it as follows, but got basically the same error as in my original post. Is the latest apple sdk incompatible with the current swift version in nixpkgs?

```nix
{
  lib,
  fetchFromGitHub,
  swift,
  swiftPackages,
  apple-sdk_15,
}:
swiftPackages.stdenv.mkDerivation {
  name = "pam-watchid";
  src = fetchFromGitHub {
    owner = "biscuitehh";
    repo = "pam-watchid";
    rev = "6061b86e96c766085718d4589c974184d86cf1d3";
    hash = "sha256-EJekXScC2Oay2ySb+xT1VusZ265WNh3JjezsbSBSEB4=";
  };
  buildInputs = [ apple-sdk_15 ];
  nativeBuildInputs = [ swift ];
  patchPhase = ''
    runHook prePatch

    substituteInPlace watchid-pam-extension.swift \
      --replace-fail \
      'return .deviceOwnerAuthenticationWithBiometricsOrWatch' \
      'return .deviceOwnerAuthenticationWithBiometricsOrCompanion'

    runHook postPatch
  '';
  buildPhase = ''
    runHook preBuild

    swiftc watchid-pam-extension.swift \
      -o pam_watchid.so \
      -emit-library \
      -Ounchecked

    runHook postBuild
  '';
  installPhase = ''
    runHook preInstall

    mkdir -p $out/lib/pam
    cp pam_watchid.so $out/lib/pam

    runHook postInstall
  '';
  meta = with lib; {
    homepage = "https://github.com/biscuitehh/pam-watchid";
    description = "PAM plugin module that allows the Apple Watch to be used for authentication";
    license = licenses.unlicense;
    maintainers = with maintainers; [ mirkolenz ];
    platforms = platforms.darwin;
  };
}
```
