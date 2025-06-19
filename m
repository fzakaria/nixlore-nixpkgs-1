From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] structurizr-cli: init at 2025.05.28
Date: Thu, 19 Jun 2025 11:29:02 +0000
Message-ID: <417630.c2987731297@nixpkgs.nixlore.dev>
In-Reply-To: <417630@nixpkgs.nixlore.dev>
References: <417630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417630#issuecomment-2987731297
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built on `x86_64-linux`. `coreutils`, `findutils` and `gnused` are there mostly to make `versionCheckHook` happy, because `gradle-application-plugin`'s launch script uses `xargs`, `tr`, `uname`, and `sed` to work. This really only isn't available when sandboxed but it's here for completeness. As of now it ships the entire kotlin compiler with it automatically, taking up 57/102 MB of the realisation... don't know it that's desirable or not...

`structurizr-cli/package.nix` but from source
```nix
{
  lib,
  stdenv,
  fetchFromGitHub,
  fetchpatch2,
  coreutils,
  findutils,
  gnused,
  jre,
  gradle,
  makeWrapper,
  versionCheckHook,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "structurizr-cli";
  version = "2025.05.28";

  src = fetchFromGitHub {
    owner = "structurizr";
    repo = "cli";
    tag = "v${finalAttrs.version}";
    hash = "sha256-bypCW7fEfSzVQHhb7wzxQUkXnoDb8QHUsPCpHV7pW/w=";
  };

  patches = [
    (fetchpatch2 {
      url = "https://patch-diff.githubusercontent.com/raw/structurizr/cli/pull/175.patch";
      hash = "sha256-WLJ8+XE8i/9H+rImTdk+MBFMRL9/9RdRQZ0IH7kRqgw=";
    })
  ];

  postPatch = ''
    substituteInPlace src/main/resources/build.properties \
      --subst-var-by BUILD_NUMBER "${finalAttrs.version}" \
      --subst-var-by BUILD_DATE "1970-01-01T00:00:00Z"
  '';

  nativeBuildInputs = [
    gradle
    makeWrapper
  ];

  mitmCache = gradle.fetchDeps {
    inherit (finalAttrs) pname;
    data = ./deps.json;
  };

  __darwinAllowLocalNetworking = true;

  gradleBuildTask = "installDist";

  installPhase = ''
    runHook preInstall

    mkdir -p $out/{bin,lib}

    cp -r build/install/structurizr-cli $out/lib/structurizr-cli

    makeWrapper $out/lib/structurizr-cli/bin/structurizr-cli $out/bin/structurizr-cli \
      --prefix PATH : "${
        lib.makeBinPath [
          coreutils
          findutils
          gnused
          jre
        ]
      }"

    runHook postInstall
  '';

  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgramArg = "version";

  strictDeps = true;

  meta = {
    description = "Structurizr CLI for publishing C4 architecture diagrams and models";
    homepage = "https://github.com/structurizr/cli";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ mhemeryck ];
    platforms = lib.platforms.all;
    mainProgram = "structurizr-cli";
    sourceProvenance = with lib.sourceTypes; [
      fromSource
      binaryBytecode
    ];
  };
})
```
