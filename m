From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: service fails to start, wrong go version is probably used for build
Date: Fri, 27 Oct 2023 14:02:42 +0000
Message-ID: <263580.c1782972802@nixpkgs.nixlore.dev>
In-Reply-To: <263580@nixpkgs.nixlore.dev>
References: <263580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263580#issuecomment-1782972802
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are such tests, yup.

On current nixpkgs master:
```
$ nix-build -A k3s.passthru.tests.single-node
...
machine # [    9.806518] k3s[925]: time="2023-10-27T14:01:35Z" level=info msg="Running containerd -c /var/lib/rancher/k3s/agent/etc/containerd/config.toml -a /run/k3s/containerd/containerd.sock --state /run/k3s/containerd --root /var/lib/rancher/k3s/agent/containerd"

machine # [    9.837871] k3s[925]: panic: flag alsologtostderr set at github.com/k3s-io/k3s/pkg/cli/cmds/log.go:78 before being defined
machine # [    9.839209] k3s[925]: goroutine 3303 [running]:
machine # [    9.839956] k3s[925]: flag.(*FlagSet).Var(0xc000128150, {0xa5d3a28, 0xe08daa9}, {0x9888c5a, 0xf}, {0x9a7caf8, 0x49})
machine # [    9.842124] k3s[925]:      flag/flag.go:1031 +0x33a
machine # [    9.842628] k3s[925]: k8s.io/klog/v2.InitFlags.func1(0xc0002811a0?)
machine # [    9.845121] k3s[925]:      k8s.io/klog/v2@v2.100.1/klog.go:437 +0x31
machine # [    9.845753] k3s[925]: flag.(*FlagSet).VisitAll(0xe08ace0?, 0xc00138ef30)
machine # [    9.846450] k3s[925]:      flag/flag.go:458 +0x42
machine # [    9.846938] k3s[925]: k8s.io/klog/v2.InitFlags(0xa60aa80?)
machine # [    9.850388] k3s[925]:      k8s.io/klog/v2@v2.100.1/klog.go:436 +0x45
machine # [    9.852087] k3s[925]: github.com/k3s-io/k3s/pkg/daemons/executor.(*Embedded).Bootstrap.func1()
machine # [    9.852948] k3s[925]:      github.com/k3s-io/k3s/pkg/daemons/executor/embed.go:61 +0x55
machine # [    9.854838] k3s[925]: created by github.com/k3s-io/k3s/pkg/daemons/executor.(*Embedded).Bootstrap in goroutine 1
machine # [    9.856134] k3s[925]:      github.com/k3s-io/k3s/pkg/daemons/executor/embed.go:54 +0x8f
machine # [    9.859256] systemd[1]: k3s.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
machine # [    9.860407] systemd[1]: k3s.service: Failed with result 'exit-code'.
machine # [    9.969818] systemd[1]: Failed to start k3s service.

<... test hangs forever and never passes>
```
In https://github.com/NixOS/nixpkgs/pull/254878, only package builds were tested, not individual packages. I think it just impacted so many packages total it wasn't practical to run all the package's tests.
