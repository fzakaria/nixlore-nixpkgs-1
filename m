From: "ToyVo" <ToyVo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dioxus-cli: 0.6.0 -> 0.6.1
Date: Tue, 24 Dec 2024 00:14:15 +0000
Message-ID: <366178.c2560458608@nixpkgs.nixlore.dev>
In-Reply-To: <366178@nixpkgs.nixlore.dev>
References: <366178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366178#issuecomment-2560458608
X-GitHub-Login: ToyVo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for what its worth I've got the wrapping of wasm-bindgen-cli working like this on my end
```nix
wasm-bindgen-cli = pkgs.wasm-bindgen-cli.override {
  version = "0.2.99";
  hash = "sha256-1AN2E9t/lZhbXdVznhTcniy+7ZzlaEp/gwLEAucs6EA=";
  cargoHash = "sha256-DbwAh8RJtW38LJp+J9Ht8fAROK9OabaJ85D9C/Vkve4=";
};
dioxus-cli = pkgs.dioxus-cli.overrideAttrs (drv: rec {
  version = "0.6.1";
  src = pkgs.fetchCrate {
    inherit version;
    pname = drv.pname;
    hash = "sha256-mQnSduf8SHYyUs6gHfI+JAvpRxYQA1DiMlvNofImElU=";
  };
  cargoDeps = drv.cargoDeps.overrideAttrs (lib.const {
    name = "${drv.cargoDeps.name}-vendor";
    inherit src;
    outputHash = "sha256-QiGnBoZV4GZb5MQ3K/PJxCfw0p/7qDmoE607hlGKOns=";
  });
  postFixup = if pkgs.stdenv.isDarwin then ''
    mkdir -p "$out/home/Library/Application Support/dioxus/wasm-bindgen"
    ln -s ${lib.getExe wasm-bindgen-cli} "$out/home/Library/Application Support/dioxus/wasm-bindgen/wasm-bindgen-${wasm-bindgen-cli.version}"
    wrapProgram $out/bin/dx \
      --set HOME $out/home
  '' else ''
    mkdir -p $out/share/dioxus/wasm-bindgen
    ln -s ${lib.getExe wasm-bindgen-cli} $out/share/dioxus/wasm-bindgen/wasm-bindgen-${wasm-bindgen-cli.version}
    wrapProgram $out/bin/dx \
      --set XDG_DATA_HOME $out/share
  '';
  checkFlags = drv.checkFlags ++ ["--skip=wasm_bindgen::test"];
  nativeBuildInputs = drv.nativeBuildInputs ++ [pkgs.makeBinaryWrapper];
});
```
where I'm using dx within another rustPlatform.buildRustPackage derivation to build a fullstack dioxus app

edit:
Its since been brought to my attention that in my case exporting the variables just before using dx within the derivation is better than wrapping
