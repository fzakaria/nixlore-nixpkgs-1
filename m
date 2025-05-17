From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ramalama: init at 0.11.3
Date: Sat, 17 May 2025 23:00:42 +0000
Message-ID: <405945.c2888626480@nixpkgs.nixlore.dev>
In-Reply-To: <405945@nixpkgs.nixlore.dev>
References: <405945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405945#issuecomment-2888626480
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure is for podman, apparently it's currently [broken](https://github.com/NixOS/nixpkgs/issues/408192) on x86_64-darwin...

```
substituteStream() in derivation podman-5.4.1: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'Makefile')
substituteStream() in derivation podman-5.4.1: WARNING: pattern /bin/bash doesn't match anything in file 'Makefile'
mkdir -p bin/darwin
/nix/store/1ys14sy4jzaclkfrwvnqvid0d8p0lawh-bash-5.2p37/bin/bash: line 1: git: command not found
CGO_ENABLED=0 GOOS=darwin GOARCH=amd64 go build \
         \
        -ldflags ' -X github.com/containers/podman/v5/libpod/define.buildInfo=315532800  -X github.com/containers/podman/v5/libpod/config._installPrefix=/nix/store/74afy3ck9j9gv
lwb83z0nkwnk43vb416-podman-5.4.1 -X github.com/containers/podman/v5/libpod/config._etcDir=/etc -X github.com/containers/podman/v5/pkg/systemd/quadlet._binDir=/nix/store/74afy3ck
9j9gvlwb83z0nkwnk43vb416-podman-5.4.1/bin -X github.com/containers/common/pkg/config.additionalHelperBinariesDir=/nix/store/74afy3ck9j9gvlwb83z0nkwnk43vb416-podman-5.4.1/libexec
/podman ' \
        -tags "remote exclude_graphdriver_btrfs btrfs_noversion exclude_graphdriver_devicemapper containers_image_openpgp" \
        -o bin/darwin/podman ./cmd/podman
# github.com/containers/podman/v5/cmd/podman
link: duplicated definition of symbol dlopen, from github.com/ebitengine/purego and github.com/ebitengine/purego
make: *** [Makefile:394: bin/darwin/podman] Error 1

```
