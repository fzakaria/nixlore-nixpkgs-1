From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vfkit 0.6.0 on x86_64-darwin
Date: Mon, 20 Jan 2025 17:03:38 +0000
Message-ID: <373493.c2602911060@nixpkgs.nixlore.dev>
In-Reply-To: <373493@nixpkgs.nixlore.dev>
References: <373493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373493#issuecomment-2602911060
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmmm, either I'm doing something wrong or this workaround does not work for me unfortunately.

I've run this:
```
nix build nixpkgs#legacyPackages.x86_64-darwin.vfkit --option sandbox true -L
```
(my nixpkgs are pinned to https://github.com/NixOS/nixpkgs/commit/5df43628fdf08d642be8ba5b3625a6c70731c19c)

and got this:
```
vfkit> In file included from ./virtualization_view.h:9:
vfkit> ./virtualization_helper.h:46:9: warning: macOS 15 API has been disabled [-W#pragma-messages]
vfkit> --- FAIL: TestStartIgnitionProvisionerServer (0.00s)
vfkit>     main_test.go:37:
vfkit>          Error Trace:    /private/tmp/nix-build-vfkit-0.6.0.drv-0/source/cmd/vfkit/main_test.go:37
vfkit>          Error:          Received unexpected error:
vfkit>                          Get "http://unix//virtiovsock": dial unix virtiovsock: connect: no such file or directory
vfkit>          Test:           TestStartIgnitionProvisionerServer
vfkit> FAIL
vfkit> FAIL     github.com/crc-org/vfkit/cmd/vfkit      0.459s
vfkit> FAIL
```
