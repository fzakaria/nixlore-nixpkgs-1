From: "simonzkl" <simonzkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoVendor: support other registries
Date: Tue, 29 Apr 2025 06:58:41 +0000
Message-ID: <377558.c2837694299@nixpkgs.nixlore.dev>
In-Reply-To: <377558@nixpkgs.nixlore.dev>
References: <377558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377558#issuecomment-2837694299
X-GitHub-Login: simonzkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently I'm working around it by using upstream `cargo vendor`. My `cargoDeps` is as follows:

```nix
stdenvNoCC.mkDerivation {
  inherit name src;

  strictDeps = true;
  impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [ "SOME_AUTH_VAR" ];
  nativeBuildInputs = [ toolchain cacert ];

  buildPhase = ''
    # ... Use SOME_AUTH_VAR to authenticate with my private cargo registry.

    cd $src
    mkdir -p $out/.cargo
    cargo vendor --locked $out | tee $out/.cargo/config.toml
    sed -i 's|directory = "[^"]*"|directory = "@vendor@"|' $out/.cargo/config.toml
    cp Cargo.lock $out
  '';

  dontUnpack = true;
  dontConfigure = true;
  dontInstall = true;
  dontFixup = true;

  outputHash = hash;
  outputHashAlgo = if hash == "" then "sha256" else null;
  outputHashMode = "recursive";
}
```

The authentication I need to do is very non-standard so it's probably not worth going into detail, but suffice it to say I need to pass in an impure env var (secret) into the nix sandbox and then set up the environment for `cargo vendor` to work.
