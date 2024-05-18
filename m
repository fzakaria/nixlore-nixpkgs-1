From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvisor: fix ldconfig path
Date: Sat, 18 May 2024 11:43:27 +0000
Message-ID: <311951.c2118794879@nixpkgs.nixlore.dev>
In-Reply-To: <311951@nixpkgs.nixlore.dev>
References: <311951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311951#issuecomment-2118794879
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
go build  -gcflags=-trimpath=/build/go/src -buildmode=pie  -o bin/containerd -ldflags '-X github.com/containerd/containerd/version.Version=v1.7.16 -X github.com/containerd/containerd/version.Revision=v1.7.16 -X github.com/containerd/containerd/version.Package=github.com/containerd/containerd -s -w ' -tags "urfave_cli_no_docs"  ./cmd/containerd
# gvisor.dev/gvisor/runsc/container
runsc/container/container.go:1953:18: syntax error: unexpected /, expected expression
error: builder for '/nix/store/yk70p6l70yslfjrxih68sqkr0q4qps89-gvisor-20240401.0.drv' failed with exit code 1;
       last 10 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/l2r5caf44ccj24csdsr2lp1m9lq8hvqb-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Building subPackage ./runsc
       > # gvisor.dev/gvisor/runsc/container
       > runsc/container/container.go:1953:18: syntax error: unexpected /, expected expression
```
