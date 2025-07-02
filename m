From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] enable signing of kernel modules with external key
Date: Wed, 02 Jul 2025 14:58:55 +0000
Message-ID: <401493.c3028203488@nixpkgs.nixlore.dev>
In-Reply-To: <401493@nixpkgs.nixlore.dev>
References: <401493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401493#issuecomment-3028203488
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Steps to test

## Generate Keys

```sh
$(nix-build -v -A linuxPackages.module-signing)/bin/kernel-module-default-keygen
```

This will generate `kernel_cert.pem` and `kernel_key.pem`.

## Move Keys to temporary directory

```sh
mkdir -p /tmp/kernel-keys
cp *.pem /tmp/kernel-keys
```

## Build Image with enabled module signing

Add this to your image config:
```nix
boot.kernelModuleSigning.enable = true;
boot.kernelModuleSigning.publicKeyPath = /tmp/kernel-keys/kernel_cert.pem;
boot.kernelModuleSigning.privateKeyPathOrUri = "/tmp/kernel-keys/kernel_key.pem";
boot.kernelModuleSigning.hashAlgorithm = "sha3-512";
```

Provide `/tmp/kernel-keys` as extra sandbox path. `--extra-sandbox-paths /tmp/kernel-keys`
