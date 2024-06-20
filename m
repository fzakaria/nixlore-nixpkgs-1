From: "liarokapisv" <liarokapisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect linker flags passed to Rust riscv32imc-unknown-none-elf cross-compiler
Date: Thu, 20 Jun 2024 13:33:02 +0000
Message-ID: <281527.c2180710071@nixpkgs.nixlore.dev>
In-Reply-To: <281527@nixpkgs.nixlore.dev>
References: <281527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281527#issuecomment-2180710071
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump. I also had this issue when cross compiling to `arm-none-eabihf`. I had to basically go through the whole debugging process that @SFrijters did.

Some thoughts:
- Is it a good idea to default  `linkerFor*` to `ccFor*` [here](https://github.com/NixOS/nixpkgs/blob/ba66cae43ec4af7c4a6387772daf7851eb56f9fa/pkgs/build-support/rust/lib/default.nix#L29) ?
- Is it a good idea to ignore the project's `.cargo/config.toml` file ?

Another workaround is to patch the cargo-build-hook directly:

```nix
cargoBuildHook = (rustPlatform.cargoBuildHook).overrideAttrs
  (
    let envVars = pkgsCross.rust.envVars; in {
      setEnv = ''
        ${envVars.setEnv} \
        CARGO_TARGET_THUMBV7EM_NONE_EABIHF_LINKER=arm-none-eabi-ld \
      '';
    }
  );
buildRustPackage = rustPlatform.buildRustPackage.override {
  inherit cargoBuildHook;
};

```
