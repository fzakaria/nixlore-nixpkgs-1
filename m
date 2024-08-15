From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s_1_28: 1.28.11+k3s2 -> 1.28.12+k3s1
Date: Thu, 15 Aug 2024 14:35:22 +0000
Message-ID: <334630.c2291406512@nixpkgs.nixlore.dev>
In-Reply-To: <334630@nixpkgs.nixlore.dev>
References: <334630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334630#issuecomment-2291406512
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Following tests are failing for me (x86_64):
> 
>     * nix run .#k3s_1_28.passthru.tests.containerd-config.driver
> 
>     * nix run .#k3s_1_28.passthru.tests.kubelet-config.driver

Whoops, guess I run the tests for the wrong k3s version... However, I tracked down why the tests are failing and I think this has never worked with `v1.28.x`. The pre-`1.29.x` versions of `kubectl` weren't able to handle the JSONstring used in the test (i.e. `{.status.conditions[?(@.type=="Ready")].status}=True`) because they split the JSONpath input on `=` and `==` . While the `v1.28.x` versions just split on every `=` (e.g. [here](https://github.com/k3s-io/kubernetes/blob/v1.28.12-k3s1/staging/src/k8s.io/kubectl/pkg/cmd/wait/wait.go#L212)), the `v1.29.x` and `v1.30.x` versions introduced a `splitJSONPathInput` function that respects `==` (e.g. [here](https://github.com/k3s-io/kubernetes/blob/v1.29.7-k3s1/staging/src/k8s.io/kubectl/pkg/cmd/wait/wait.go#L270) and [here](https://github.com/k3s-io/kubernetes/blob/v1.30.3-k3s1/staging/src/k8s.io/kubectl/pkg/cmd/wait/wait.go#L270)).

I try to find previous runs of ofborg for `v1.28.x` and the JSONpath test, but can't find any. Ofborg seems to only run tests with the newest version? For instance, [these](https://github.com/NixOS/nixpkgs/runs/28130301152) are the logs of the tests that introduced the JSONpath input initially, they were only run for `v1.30.2`.

Do you know how ofborg decides how to run tests? Does just take the `k3s` package and ignores other versions?

Anyway, I think we should rewrite both tests to use `jq` for json processing instead of JSONpath (which is only partially supported by kubectl anyway...).
