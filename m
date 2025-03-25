From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich: 1.129.0 -> 1.130.3
Date: Tue, 25 Mar 2025 22:26:45 +0000
Message-ID: <393108.c2752687001@nixpkgs.nixlore.dev>
In-Reply-To: <393108@nixpkgs.nixlore.dev>
References: <393108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393108#issuecomment-2752687001
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > immich: fix npmDeps build failure
> 
> I don't understand. The build succeeds on master.

I have checked out the merge base of my branch (9e492172209fb7335438a9b000aa54cfe4efa6fa)

```console
$ git checkout 9e492172209fb7335438a9b000aa54cfe4efa6fa
$ nix build -vLf . immich.npmDeps
$ # ^ cached
$ nix build -vLf . immich.npmDeps --rebuild
checking outputs of '/nix/store/3kh37z9ccbr7r1hbd6lrfb2z9a61vv3z-immich-1.129.0-npm-deps.drv'...
immich> Running phase: unpackPhase
immich> unpacking source archive /nix/store/39blq2vdh77a95b1fmpwjmsisr9hxpri-source/server
immich> source root is server
immich> Running phase: patchPhase
immich> ln: failed to create symbolic link '/build/bin/c++filt' -> '': No such file or directory
error: builder for '/nix/store/3kh37z9ccbr7r1hbd6lrfb2z9a61vv3z-immich-1.129.0-npm-deps.drv' failed with exit code 1;
       last 5 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/39blq2vdh77a95b1fmpwjmsisr9hxpri-source/server
       > source root is server
       > Running phase: patchPhase
       > ln: failed to create symbolic link '/build/bin/c++filt' -> '': No such file or directory
       For full logs, run 'nix log /nix/store/3kh37z9ccbr7r1hbd6lrfb2z9a61vv3z-immich-1.129.0-npm-deps.drv'.
```
