From: "bleetube" <bleetube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] albyhub: init at 1.17.1
Date: Mon, 02 Jun 2025 16:28:44 +0000
Message-ID: <368929.c2931498115@nixpkgs.nixlore.dev>
In-Reply-To: <368929@nixpkgs.nixlore.dev>
References: <368929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368929#issuecomment-2931498115
X-GitHub-Login: bleetube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds, and it is ready for review again. If it looks good, I can squash it into a single init commit.

Took me awhile to sort out a few things
- a new version ldk-node submodule needed LIBCLANG_PATH and cflag variables set
- hub needed `proxyVendor` enabled so that it pulls down C sources when building the go-secp256k1-zkp module
- hub needed a preFixup patchelf --set-rpath because autopatchelf runs in postfixup
This package also has a lot of hashes to maintain!

For reference, here are my notes for updates:

## Updating  Tasks

* Change the version and the hash in ldk-node-go
* Change the version, the hash, and the cargoHash in ldk-node
* Change version, the hash, the vendorHash, and the yarnLock hash in package.nix

### ldk-node-go

The version string in go.mod for ldk-node-go and glably-go is a psuedo-version like `v0.0.0-YYYYMMDDHHMMSS-abcdefabcdef` where the last 12 characters are the commit hash prefix.

Get the pinned ldk-node-go version from `hub/go.sum` and update ldk-node-go/default.nix with it.

```sh
pushd ~/src/hub
git fetch
grep ldk-node-go go.sum | head -n1 | awk '{print $2}'
grep go-secp256k1-zkp go.sum | head -n1 | awk '{print $2}'
popd
```

Since the getAlby/ldk-node repo doesn't contain a go.sum or any indication of a specific version, we can look at the commit dates to correlate which getAlby/ldk-node commit corresponds to getAlby/ldk-node-go. TODO: request upstream to provide a lockfile so we can get a definitively pinned version

```sh
pushd ~/src/ldk-node-go
git fetch
git log
popd
```

Create and use the psuedo version in ldk-node/default.nix

I also created a python script for generating psuedo versions. Managing updates should hopefully be minimal effort for me, moving foward at least. Whew!
