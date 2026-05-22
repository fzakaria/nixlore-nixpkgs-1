From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] explo: init at 1.0.1
Date: Fri, 22 May 2026 12:24:54 +0000
Message-ID: <421299.c4518614932@nixpkgs.nixlore.dev>
In-Reply-To: <421299@nixpkgs.nixlore.dev>
References: <421299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421299#issuecomment-4518614932
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my current package.nix version:
```nix
{
  lib,
  buildGoModule,
  buildNpmPackage,
  fetchFromGitHub,
  versionCheckHook,
  nix-update-script,
}:

buildGoModule (finalAttrs: {
  pname = "explo";
  version = "1.0.1";

  src = fetchFromGitHub {
    owner = "LumePart";
    repo = "Explo";
    tag = "v${finalAttrs.version}";
    hash = "sha256-EKYn2FE99H44Apxx8LTV794CRtdJR82o32oTh3qg5+w=";
  };

  webui = buildNpmPackage {
    inherit (finalAttrs)
      pname
      version
      src
      meta
      ;

    sourceRoot = "${finalAttrs.src.name}/src/web/frontend";

    npmDepsHash = "sha256-MIZqj7eWKOBMX9iw7P8Xd/nRFqi+F9iLBvgTVnvt6Mo=";

    buildPhase = ''
      runHook preBuild

      npx vite build --outDir dist

      runHook postBuild
    '';

    installPhase = ''
      runHook preInstall

      mkdir -p $out
      cp -r dist/* $out

      runHook postInstall
    '';
  };

  vendorHash = "sha256-DUs3rkDtna6vLjFwNzVdfeUeo3UTGbMf2buXAcJLJwE=";

  preBuild = ''
    mkdir -p src/web/dist
    cp -r ${finalAttrs.webui}/* src/web/dist
  '';

  postInstall = ''
    mv $out/bin/main $out/bin/explo
    mkdir -p $out/share/explo
    cp src/downloader/youtube_music/search_ytmusic.py $out/share/explo/
  '';

  nativeInstallCheckInputs = [ versionCheckHook ];

  passthru.updateScript = nix-update-script {
    extraArgs = [
      "--subpackage"
      "webui"
    ];
  };

  meta = {
    description = "Spotify's \"Discover Weekly\" for self-hosted music systems";
    homepage = "https://github.com/LumePart/Explo/";
    changelog = "https://github.com/${finalAttrs.src.owner}/${finalAttrs.src.repo}/releases/tag/${finalAttrs.src.tag}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ lilacious ];
    mainProgram = "explo";
  };
})
```

I also built a module around explo for running the scheduled featchers, but that would be a different PR.
And if you want, you can add me to the list of maintainers since I am already using explo and I am intersted in it working in the future!
`package.nix`: https://github.com/arunoruto/flake/blob/main/packages/top-level/explo/package.nix
`module.nix`: https://github.com/arunoruto/flake/blob/main/modules/nixos/services/media/explo/module.nix
