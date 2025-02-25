From: "bleetube" <bleetube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] albyhub: init at 1.17.1
Date: Tue, 25 Feb 2025 01:51:35 +0000
Message-ID: <368929.c2680161482@nixpkgs.nixlore.dev>
In-Reply-To: <368929@nixpkgs.nixlore.dev>
References: <368929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368929#issuecomment-2680161482
X-GitHub-Login: bleetube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Below are my notes for updating this package.

## Updates

The version string in go.mod for ldk-node-go and glably-go is a psuedo-version like `v0.0.0-YYYYMMDDHHMMSS-abcdefabcdef` where the last 12 characters are the commit hash prefix.

### breez-sdk

Look at [go.sum](https://github.com/getAlby/hub/blob/v1.14.3/go.sum) to determine the required version and update breez-sdk-go/default.nix
```sh
grep breez-sdk-go go.sum
github.com/breez/breez-sdk-go v0.5.2 h1:frqX14cKTM2egWP7C53u3SzBkYQrgx9P7si/Ig9Droo=
github.com/breez/breez-sdk-go v0.5.2/go.mod h1:EalYMEeQVwRzr6UXnF4QpLlpuWNwQQN9xwtDKNIutBo=
```
### glalby

Look at [go.sum](https://github.com/getAlby/hub/blob/v1.14.3/go.sum) to determine the required version and update glalby-go/default.nix
```sh
grep glably-go go.sum
github.com/getAlby/glalby-go v0.0.0-20240621192717-95673c864d59 h1:fSqdXE9uKhLcOOQaLtzN+D8RN3oEcZQkGX5E8PyiKy0=
github.com/getAlby/glalby-go v0.0.0-20240621192717-95673c864d59/go.mod h1:ViyJvjlvv0GCesTJ7mb3fBo4G+/qsujDAFN90xZ7a9U=
```
### ldk-node

Look at [go.sum](https://github.com/getAlby/hub/blob/v1.14.3/go.sum) to determine the required version and update ldk-node-go/default.nix
```sh
grep ldk-node-go go.sum
github.com/getAlby/ldk-node-go v0.0.0-20241211081207-8911834564db h1:jHUCoYD74IwOsMOc/99ACajlBNwfTy72AX+e5PoPwwo=
github.com/getAlby/ldk-node-go v0.0.0-20241211081207-8911834564db/go.mod h1:8BRjtKcz8E0RyYTPEbMS8VIdgredcGSLne8vHDtcRLg=
```
### albyhub

Update hashes in [package.nix](./package.nix) and build the package:
```sh
nix-build -E 'with import <nixpkgs> {}; callPackage ./package.nix {}'
```
