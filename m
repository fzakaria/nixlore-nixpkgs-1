From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: talosctl go vendor FOD fails to assemble with go 1.20, worked with 1.19
Date: Fri, 03 Nov 2023 11:22:23 +0000
Message-ID: <264127.c1792267906@nixpkgs.nixlore.dev>
In-Reply-To: <264127@nixpkgs.nixlore.dev>
References: <264127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264127#issuecomment-1792267906
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I understand what's going on - if I replace `vendorHash` with a fake hash, the FOD producing the go vendor dir *fails*, with the following message:

```
error: build of '/nix/store/1nj7q7zdqbf12x51v0qs8fh6l2w57zcf-talosctl-1.5.4-go-modules.drv' on 'ssh://root@box.flokli.de' failed: builder for '/nix/store/1nj7q7zdqbf12x51v0qs8fh6l2w57zcf-talosctl-1.5.4-go-modules.drv' failed with exit code 1
error: builder for '/nix/store/1nj7q7zdqbf12x51v0qs8fh6l2w57zcf-talosctl-1.5.4-go-modules.drv' failed with exit code 1;
       last 10 log lines:
       > go: downloading github.com/spf13/cast v1.5.0
       > go: downloading github.com/mitchellh/mapstructure v1.5.0
       > go: downloading github.com/spf13/jwalterweatherman v1.1.0
       > go: downloading github.com/pelletier/go-toml/v2 v2.0.6
       > go: downloading github.com/subosito/gotenv v1.4.1
       > go: downloading github.com/magiconair/properties v1.8.7
       > go: downloading github.com/hashicorp/hcl v1.0.0
       > go: downloading gopkg.in/ini.v1 v1.67.0
       > go: updates to go.mod needed; to update it:
       >         go mod tidy
```

This might be a change in behaviour with `go_1_20`, and as we switched to that builder at around the same time, chances are this build with 1.19 just fine, but 1.20 is more picky.

cc @doronbehar @Artturin @zowoq
