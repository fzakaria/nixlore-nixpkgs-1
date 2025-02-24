From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: air-formatter
Date: Mon, 24 Feb 2025 14:16:43 +0000
Message-ID: <384760.c2678549678@nixpkgs.nixlore.dev>
In-Reply-To: <384760@nixpkgs.nixlore.dev>
References: <384760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384760#issuecomment-2678549678
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

try debugging why and where its calling the "ln".

Error:
```bash
       > ln: failed to create symbolic link '/nix/store/7xwqi7xdkd4vwvwphipvgdgbaf1hbwml-cargo-vendor-dir/tower-lsp-0.20.0/j4rj6skf6r67ii9iz7vqfhb5mkaxhc7v-tower-lsp-0.20.0': Permission denied
```

My take:
```nix
{
  lib,
  rustPlatform,
  fetchFromGitHub,
  pkg-config,
}:

rustPlatform.buildRustPackage rec {
  pname = "air";
  version = "0.4.0";

  src = fetchFromGitHub {
    owner = "posit-dev";
    repo = "air";
    tag = "${version}";
    hash = "sha256-BUbOG4D5UD+Z8Cpr4qodUrM3FFcMwjBd4M/YdPZPtpM=";
  };

  cargoLock = {
    lockFile = "${src}/Cargo.lock";
    outputHashes = {
      "biome_console-0.5.7" = "sha256-kEdA+o2ONthHQl7Nt6rVv6Kkt9LoqCeow/N5i5gkAVs=";
      "tower-lsp-0.20.0" = "sha256-XifEnsyyu7lATo5fdlmW5oM3RKCx7RtwryNUVGYIPLU=";
      "tree-sitter-r-1.1.0" = "sha256-ryKgJ+3dv/O2AN5zIGtQnKml0zU0/s4Io8Tumpm62Gc=";
    };
  };
  useFetchCargoVendor = false;

  nativeBuildInputs = [ pkg-config ];

  meta = {
    description = " R formatter and language server ";
    homepage = "https://github.com/posit-dev/air";
    changelog = "https://github.com/posit-dev/air/blob/${src.tag}/CHANGELOG.md";
    license = lib.licenses.mit;
    mainProgram = "air";
    maintainers = [ lib.maintainers.hakan-demirli ];
    platforms = lib.platforms.linux;
  };
}

```
