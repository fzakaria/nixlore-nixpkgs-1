From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: stalwart-mail.webadmin
Date: Sun, 03 Nov 2024 13:28:53 +0000
Message-ID: <352874.c2453428526@nixpkgs.nixlore.dev>
In-Reply-To: <352874@nixpkgs.nixlore.dev>
References: <352874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352874#issuecomment-2453428526
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use this as a workaround until the PR this the relevant branches.

```nix
    nixpkgs.config.packageOverrides = pkgs: {
      stalwart-mail = pkgs.stalwart-mail.overrideAttrs (old: {
        passthru.webadmin = pkgs.stalwart-mail.webadmin.override {
          wasm-bindgen-cli = pkgs.wasm-bindgen-cli.override {
            version = "0.2.93";
            hash = "sha256-DDdu5mM3gneraM85pAepBXWn3TMofarVR4NbjMdz3r0=";
            cargoHash = "sha256-birrg+XABBHHKJxfTKAMSlmTVYLmnmqMDfRnmG6g/YQ=";
          };
        };
      });
    };
```
