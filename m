From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrsh: init at 0.143
Date: Mon, 10 Feb 2025 22:06:59 +0000
Message-ID: <375328.r2607146568@nixpkgs.nixlore.dev>
In-Reply-To: <375328@nixpkgs.nixlore.dev>
References: <375328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375328#pullrequestreview-2607146568
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Maybe a small tool could be installed into `$out/bin` to make it more straight-forward to launch this? `thttpd` is currently borked, so maybe smth like:

```nix
stdenv.mkDerivation {

  # other stuff

  nativeBuildInputs = [
    makeWrapper
  ];

  installPhase = let
    launcher = writeShellApplication {
      name = "xrsh-launcher";
      runtimeInputs = [ python3Packages.twisted ];
      text = ''
        XRSH_ROOT="''${1}"
        XRSH_PORT="''${XRSH_PORT-8080}"

        exec twistd -n web --listen "tcp:''${XRSH_PORT}" --path "''${XRSH_ROOT}"
      '';
    };
  in ''
    runHook preInstall

    mkdir -p $out/{bin,share/xrsh}
    cp -r -t $out/share/xrsh index.html src xrsh.ico xrsh.svg

    makeWrapper ${lib.getExe launcher} $out/bin/xrsh
      --add-flags "${placeholder "out"}/share/xrsh"
    # ^ could also be "${placeholder "out"}/share/xrsh/src" to skip the initial page w/ a broken download button and launch straight into the application

    runHook postInstall
  '';

  meta = {
    # other attrs
    mainProgram = "xrsh";
  };
}
```

(No promise that `nixfmt` will be happy with this code style, haven't nailed that down quite yet.)

Also, change the package-initting commit's title to `xrsh: init at 0.142` please.
