From: "ianmjones" <ianmjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wails: fix build on darwin
Date: Wed, 06 Mar 2024 00:02:39 +0000
Message-ID: <293576.c1979839360@nixpkgs.nixlore.dev>
In-Reply-To: <293576@nixpkgs.nixlore.dev>
References: <293576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293576#issuecomment-1979839360
X-GitHub-Login: ianmjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @afh,

Thanks for adding support for darwin, I don't have the ability to test on nix-darwin, so appreciate it.

In fact, would you mind adding yourself as a maintainer of the package so that someone who uses Wails on macOS can give any future releases a test?

nixpkgs-review gave the following output:

![2024-03-05T23:35:28,157362452+00:00](https://github.com/NixOS/nixpkgs/assets/4710/b45c0d88-96fe-4a7e-8210-db28b6457ca1)

Afterwards, I installed `wails` from that build, and tested building `snippetexpandergui` locally (I'm the author of that software), and creating and building a brand new app with `wails`, worked fine. :shrug: 

There's not much extra to be learnt from the full log:

```
nix-store -l /nix/store/fr50rr5q4crjx75pvkj90rqsfg78iivg-snippetexpandergui-1.0.1.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/7rk0jg7wgcsvj294zky593p8flnvh1ha-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
Building subPackage .
go: downloading github.com/godbus/dbus/v5 v5.1.0
go: downloading github.com/wailsapp/wails/v2 v2.6.0
go: downloading github.com/gofrs/uuid v4.4.0+incompatible
go: downloading github.com/spf13/pflag v1.0.5
go: downloading github.com/leaanthony/slicer v1.6.0
go: downloading github.com/pkg/errors v0.9.1
go: downloading github.com/leaanthony/go-ansi-parser v1.6.1
go: downloading github.com/samber/lo v1.38.1
go: downloading github.com/tkrajina/go-reflector v0.5.6
go: downloading github.com/pkg/browser v0.0.0-20210911075715-681adbf594b8
go: downloading golang.org/x/sys v0.14.0
go: downloading github.com/wailsapp/mimetype v1.4.1
go: downloading golang.org/x/net v0.18.0
go: downloading github.com/rivo/uniseg v0.4.4
go: downloading golang.org/x/exp v0.0.0-20231110203233-9a3e6036ecaa
# git.sr.ht/~ianmjones/snippetexpander/cmd/snippetexpandergui
/nix/store/hkzgcfj86jzzpayghzvy09xpvjg4xmac-go-1.21.7/share/go/pkg/tool/linux_amd64/link: running gcc failed: exit status 1
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: cannot find crt1.o: No such file or directory
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: cannot find crti.o: No such file or directory
/nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: cannot find -lgcc_s: No such file or directory
collect2: error: ld returned 1 exit status
```
