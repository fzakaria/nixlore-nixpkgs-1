From: "nyawox" <nyawox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: 2024.12.1 -> 2025.1.1
Date: Wed, 15 Jan 2025 11:57:37 +0000
Message-ID: <374021.c2592545909@nixpkgs.nixlore.dev>
In-Reply-To: <374021@nixpkgs.nixlore.dev>
References: <374021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374021#issuecomment-2592545909
X-GitHub-Login: nyawox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey not sure if i feel comfortable contributing to nixpkgs yet (after what happened to governance last year), but i'd like to at least share some insights here I've discovered personally when attempting to package the latest version:

1. libsecrets has been [replaced](https://redirect.github.com/bitwarden/clients/pull/11900) with oo7
2. electron must be updated to version 33
3. you can easily fix [#347350](https://redirect.github.com/NixOS/nixpkgs/issues/347350) by adding the following to preBuild phase:

```nix
pushd apps/desktop/desktop_native/proxy
cargo build --bin desktop_proxy --release
popd
```

copy the result binary in installPhase:
```nix
cp -r apps/desktop/desktop_native/target/release/desktop_proxy $out/bin
```

also modify `.mozilla/native-messaging-hosts/com.8bit.bitwarden.json` to refer to `${pkgs.bitwarden-desktop}/bin/desktop_proxy`.

4. at least until recent nightly build, npmConfigHook failed without setting `ESBUILD_BINARY_PATH`. even then, I couldn't figure out how to build since both Angular and Vite depend on different esbuild versions. i'm not familiar with js/ts ecosystem and this can be a caching issue or smth that has been fixed on stable release, idk. haven't tried to upgrade to stable release yet. i'm running pre angular update revision
5. biometric.unix.main.ts has been renamed to os-biometrics-linux.service.ts and patches, installPhase must be updated
