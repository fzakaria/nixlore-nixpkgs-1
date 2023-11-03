From: "selfuryon" <selfuryon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: talosctl go vendor FOD fails to assemble with go 1.20, worked with 1.19
Date: Fri, 03 Nov 2023 09:28:14 +0000
Message-ID: <264127.c1792114289@nixpkgs.nixlore.dev>
In-Reply-To: <264127@nixpkgs.nixlore.dev>
References: <264127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264127#issuecomment-1792114289
X-GitHub-Login: selfuryon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! I also faced with that. I cannot build it in the latest nixos-unstable:
```json
# flake.lock
...
    "nixpkgs": {
      "locked": {
        "lastModified": 1696019113,
        "narHash": "sha256-X3+DKYWJm93DRSdC5M6K5hLqzSya9BjibtBsuARoPco=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "f5892ddac112a1e9b3612c39af1b72987ee5783a",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
...
```
with the same error:
```console
$ nix build nixpkgs#talosctl
error: builder for '/nix/store/cf4xm0mgzd6aflkapzapvkkxq47z0za3-talosctl-1.5.4-go-modules.drv' failed with exit code 1;
       last 10 log lines:
       > go: downloading github.com/spf13/cast v1.5.0
       > go: downloading github.com/mitchellh/mapstructure v1.5.0
       > go: downloading github.com/hashicorp/hcl v1.0.0
       > go: downloading github.com/subosito/gotenv v1.4.1
       > go: downloading github.com/spf13/jwalterweatherman v1.1.0
       > go: downloading github.com/magiconair/properties v1.8.7
       > go: downloading github.com/pelletier/go-toml/v2 v2.0.6
       > go: downloading gopkg.in/ini.v1 v1.67.0
       > go: updates to go.mod needed; to update it:
       >        go mod tidy
       For full logs, run 'nix log /nix/store/cf4xm0mgzd6aflkapzapvkkxq47z0za3-talosctl-1.5.4-go-modules.drv'.
error: 1 dependencies of derivation '/nix/store/6rnzsfsb7y7xllacwrp2sw4y0175yq4h-talosctl-1.5.4.drv' failed to build
```

And I also cannot build it in the latest master ([13f373](https://github.com/NixOS/nixpkgs/commit/13f373eab6f2b2b366701652372af5cee099f637)):
```console
$ git log --pretty=oneline -3
13f373eab6f2b2b366701652372af5cee099f637 (HEAD -> master, origin/master, origin/HEAD) Merge pull request #265137 from r-ryantm/auto-update/osv-scanner
9ac60d31c0fa0bb2bbd7d166c4eaf19e9ba8db35 eiwd: init at 2.8-1 (#208844)
09fe82d7b12517a1e3949fc4421d6020f094d10c Merge pull request #265123 from JerrySM64/update-linux-lqx
$ nix-build -A talosctl
these 2 derivations will be built:
  /nix/store/cf4xm0mgzd6aflkapzapvkkxq47z0za3-talosctl-1.5.4-go-modules.drv
  /nix/store/6rnzsfsb7y7xllacwrp2sw4y0175yq4h-talosctl-1.5.4.drv
building '/nix/store/cf4xm0mgzd6aflkapzapvkkxq47z0za3-talosctl-1.5.4-go-modules.drv'...
unpacking sources
unpacking source archive /nix/store/z04f0gnihfz9ifs0cvz8qs1jpmfyzqdz-source
source root is source
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
building
go: downloading github.com/siderolabs/crypto v0.4.1
go: downloading github.com/siderolabs/gen v0.4.5
go: downloading google.golang.org/grpc v1.57.1
go: downloading github.com/spf13/cobra v1.7.0
go: downloading github.com/siderolabs/go-circular v0.1.0
go: downloading github.com/siderolabs/go-retry v0.3.2
go: downloading github.com/mattn/go-isatty v0.0.19
go: downloading golang.org/x/sync v0.3.0
go: downloading github.com/cosi-project/runtime v0.3.1
go: downloading github.com/siderolabs/go-debug v0.2.3
go: downloading github.com/siderolabs/grpc-proxy v0.4.0
go: downloading github.com/unix4ever/yaml v0.0.0-20220527175918-f17b0f05cf2c
go: downloading github.com/dustin/go-humanize v1.0.1
...
go: downloading github.com/spf13/jwalterweatherman v1.1.0
go: downloading github.com/subosito/gotenv v1.4.1
go: downloading github.com/magiconair/properties v1.8.7
go: updates to go.mod needed; to update it:
        go mod tidy
error: builder for '/nix/store/cf4xm0mgzd6aflkapzapvkkxq47z0za3-talosctl-1.5.4-go-modules.drv' failed with exit code 1;
       last 10 log lines:
       > go: downloading github.com/mitchellh/mapstructure v1.5.0
       > go: downloading github.com/hashicorp/hcl v1.0.0
       > go: downloading gopkg.in/ini.v1 v1.67.0
       > go: downloading github.com/spf13/cast v1.5.0
       > go: downloading github.com/pelletier/go-toml/v2 v2.0.6
       > go: downloading github.com/spf13/jwalterweatherman v1.1.0
       > go: downloading github.com/subosito/gotenv v1.4.1
       > go: downloading github.com/magiconair/properties v1.8.7
       > go: updates to go.mod needed; to update it:
       >        go mod tidy
       For full logs, run 'nix log /nix/store/cf4xm0mgzd6aflkapzapvkkxq47z0za3-talosctl-1.5.4-go-modules.drv'.
error: 1 dependencies of derivation '/nix/store/6rnzsfsb7y7xllacwrp2sw4y0175yq4h-talosctl-1.5.4.drv' failed to build
```
