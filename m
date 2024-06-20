From: "liarokapisv" <liarokapisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect linker flags passed to Rust riscv32imc-unknown-none-elf cross-compiler
Date: Thu, 20 Jun 2024 16:01:45 +0000
Message-ID: <281527.c2181048840@nixpkgs.nixlore.dev>
In-Reply-To: <281527@nixpkgs.nixlore.dev>
References: <281527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281527#issuecomment-2181048840
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @n8henrie The https://github.com/SFrijters/esp32-c3-nix-rust-test repo contains the information about my debugging process, but a much cleaner example currently lives in https://github.com/SFrijters/nix-qemu-esp32c3-rust-example/ . I recently bumped the toolchain to 1.78.0, `esp-hal` to 0.18.0, uses a pretty recent nixpkgs, and I cleaned up the `Cargo.toml` file a bit (and I have another example project - also still based on your blog post - in a private repo that also managed the 0.6.0 version bump for `esp-wifi` in addition to these changes).
> 
> But, it also still uses the oxalica overlay. I still don't know enough to want to try and get rid of that as well, I'm pretty happy with the current situation, apart from the linker flag hack.
> 
> @liarokapisv It feels like there must be some smallish tweak to [the code you linked](https://github.com/NixOS/nixpkgs/blob/ba66cae43ec4af7c4a6387772daf7851eb56f9fa/pkgs/build-support/rust/lib/default.nix#L29) and/or adjacent code that can be made to fix the issue, but I don't know enough about the impacts on other platforms that I don't use myself.

The main issue is that `linkerFor*` variables are later used for `CARGO_TARGET_*_LINKER`. This is then directly set when calling cargo build in cargo's build hook through the setEnv string. The linker is set to `ccForTarget` by default. This means that the build will fail if ever passed linker-only flags that are not known by the active compiler. For example lto ends up appending `--gc-section`s to the linker which is not usable by gcc durectly, it needs to be passed to ld instead. Using cc as the linker is most likely wrong for most configurations and only works as long as no linker-specific flags are passed by the build system.
