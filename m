From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.darwin: bootstrap darwin using updated tools (resurrected)
Date: Mon, 08 Apr 2024 12:01:02 +0000
Message-ID: <302387.c2042564258@nixpkgs.nixlore.dev>
In-Reply-To: <302387@nixpkgs.nixlore.dev>
References: <302387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302387#issuecomment-2042564258
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ping @lovesegfault for tools update (thanks!): info here https://github.com/NixOS/nixpkgs/pull/302387#issuecomment-2041524685

no xz backdoors in this round:

```
$ git checkout d03a4482228d4d6dbd2d4b425b6dfcd49ebe765f
HEAD is now at d03a4482228d

$ nix-build -A freshBootstrapTools.bootstrapFiles
/nix/store/38ivab6cy7awrz8ni7csm78wyyvzly7f-unpack
$ /nix/store/38ivab6cy7awrz8ni7csm78wyyvzly7f-unpack/bin/xz --version
xz (XZ Utils) 5.4.6
liblzma 5.4.6

$ nix-build -A freshBootstrapTools.bootstrapFiles --argstr system x86_64-darwin
/nix/store/xy5swsli302v0c0qzwfbh31y24dbjpkw-unpack
$ /nix/store/xy5swsli302v0c0qzwfbh31y24dbjpkw-unpack/bin/xz --version
xz (XZ Utils) 5.4.6
liblzma 5.4.6
```
