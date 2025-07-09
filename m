From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llama-swap: init at v137 & llama-swap: init module
Date: Wed, 09 Jul 2025 13:03:40 +0000
Message-ID: <417516.c3052598654@nixpkgs.nixlore.dev>
In-Reply-To: <417516@nixpkgs.nixlore.dev>
References: <417516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417516#issuecomment-3052598654
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, thanks for the addition of the UI to the package, I was not aware of it when i created this PR 😅.

In all fairness it was only added in the next version after your initial PR so it's rather difficult to blame you for not being able to see into the future! ;-)

> modify the service to use systemd.user.services.llama-swap to replace systemd.services.llama-swap

Yes, exactly this and this is why I said that it really belongs in `home-manager` instead, but unfortunately hm isn't a part of nixos proper so this is why this is the best alternative option.

The problem with user services in nixos is that it's a little ugly to activate for individual users and why I wouldn't personally use the nixos module but rather my home-made hm module (which I really should upstream too....)

`llama-swap` is a fast moving project so here are the details for v137 - feel free to adopt as you see fit.
```nix
{
  lib,
  buildGoModule,
  buildNpmPackage,
  fetchFromGitHub,
  versionCheckHook,
}:

let
  version = "137";

  src = fetchFromGitHub {
    owner = "mostlygeek";
    repo = "llama-swap";
    rev = "v${version}";
    hash = "sha256-DyAbZMTy4gvmF8HnUJ5B4ypIqhL9MDS7zBzeQfapFD8=";
  };

  ui = buildNpmPackage (finalAttrs: {
    pname = "llama-swap-ui";
    inherit version src;

    postPatch = ''
      substituteInPlace vite.config.ts \
        --replace-fail '../proxy/ui_dist' '${placeholder "out"}/ui_dist'
    '';

    sourceRoot = "source/ui";

    npmDepsHash = "sha256-smdqD1X9tVr0XMhQYpLBZ57/3iP8tYVoVJ2wR/gAC3w=";

    postInstall = ''
      rm -rf $out/lib
    '';

    meta = {
      description = "llama-swap - UI";
      license = lib.licenses.mit;
      maintainers = with lib.maintainers; [ peterhoeg ];
      platform = lib.platforms.linux;
    };
  });

in
buildGoModule rec {
  pname = "llama-swap";
  inherit version src;

  vendorHash = "sha256-nSdvqYVBBVIdoa991bLVwfHPGAO4OHzW8lEQPQ6cuMs=";

  preBuild = ''
    cp -r ${ui}/ui_dist proxy/
  '';

  subPackages =
    [
      "."
      "proxy"
    ]
    ++ lib.optionals doCheck [
      "misc/process-cmd-test"
      "misc/simple-responder"
    ];

  nativeBuildInputs = [ versionCheckHook ];

  ldflags = [
    "-X main.version=${version}"
    "-X main.date=unknown"
    "-X main.commit=v${version}"
  ];

  postInstall = ''
    install -Dm444 -t $out/share/doc/${pname} *.md *.yaml
    cp -r examples $out/share/doc/${pname}/
  '';

  # need to adjust proxy/helpers_test.go for it to find the binaries
  doCheck = false;
  # if we run the tests in installCheckPhase instead, adjust this
  postCheck = ''
    rm -f $out/bin/{process-cmd-test,simple-responder}
  '';

  doInstallCheck = true;
  versionCheckProgramArg = "-version";

  meta = {
    description = "Model swapping for llama.cpp (or any local OpenAPI compatible server)";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ peterhoeg ];
    platform = lib.platforms.linux;
    mainProgram = "llama-swap";
  };
}
```
An alternative approach is just to do the package first (which is rather uncontroversial) while we hammer out the details of the nixos module. That's your call of course.

I don't have any macs to test on, but if @jwiegley says it works then it does!
