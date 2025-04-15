From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-ament-build: init at 0.1.9
Date: Tue, 15 Apr 2025 11:01:04 +0000
Message-ID: <398799.c2804667397@nixpkgs.nixlore.dev>
In-Reply-To: <398799@nixpkgs.nixlore.dev>
References: <398799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398799#issuecomment-2804667397
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can package from the original repo and submit just the generated Cargo.lock in Nixpkgs, and then replace `cargoHash = ...` with
> 
> ```nix
> cargoLock.lockFile = ./Cargo.lock;
> ```

As you can see, this doesn't work:
```sh
this derivation will be built:
  /nix/store/xmfw60273gb0fx75m8k94n253a0dqcfw-cargo-ament-build-0.1.9.drv
building '/nix/store/xmfw60273gb0fx75m8k94n253a0dqcfw-cargo-ament-build-0.1.9.drv'...
error: builder for '/nix/store/xmfw60273gb0fx75m8k94n253a0dqcfw-cargo-ament-build-0.1.9.drv' failed with exit code 1;
       last 11 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/linfjbbk3z0gvq7ji4pysg6dh64cdz4d-source
       > source root is source
       > Executing cargoSetupPostUnpackHook
       > Finished cargoSetupPostUnpackHook
       > Running phase: patchPhase
       > Executing cargoSetupPostPatchHook
       > Validating consistency between /build/source/Cargo.lock and /build/cargo-vendor-dir/Cargo.lock
       > /nix/store/9q848nyysljzqgi1wd8hzj8yr7psh9xm-diffutils-3.10/bin/diff: /build/source/Cargo.lock: No such file or directory
       > ERROR: Missing Cargo.lock from src. Expected to find it at: /build/source/Cargo.lock
       > Hint: You can use the cargoPatches attribute to add a Cargo.lock manually to the build.
       For full logs, run:
         nix log /nix/store/xmfw60273gb0fx75m8k94n253a0dqcfw-cargo-ament-build-0.1.9.drv
```
